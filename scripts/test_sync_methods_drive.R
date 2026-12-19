#!/usr/bin/env Rscript
# Unit tests for the network-free rule in scripts/sync_methods_drive.R (md_action(), md_files()).
#
#   Rscript scripts/test_sync_methods_drive.R
#
# sync_methods_drive.R is sys.nframe()==0-guarded, so source()-ing it here touches no network.
suppressMessages(librarian::shelf(testthat, here, quiet = TRUE))
source(here::here("scripts/sync_methods_drive.R"))

e <- list(doc_id = "d1", git_sha256 = "g1", export_sha256 = "x1")

test_that("push: create a missing Doc, skip an unchanged one, update when git changed", {
  expect_equal(md_action(NULL, "g1", NA, "push"), "create")
  expect_equal(md_action(list(doc_id = ""), "g1", NA, "push"), "create")
  expect_equal(md_action(e, "g1", "x1", "push"), "skip")
  expect_equal(md_action(e, "g2", "x1", "push"), "update")
})

test_that("push never overwrites an edit nobody pulled, unless forced", {
  expect_equal(md_action(e, "g1", "x2", "push"), "refuse")
  expect_equal(md_action(e, "g2", "x2", "push"), "refuse")
  expect_equal(md_action(e, "g1", "x2", "push", force = TRUE), "update")
})

test_that("pull: an edit is an export that differs from the one recorded, never from git's text", {
  expect_equal(md_action(e, "g1", "x1", "pull"), "none")      # untouched Doc: no diff, whatever its spelling
  expect_equal(md_action(e, "g2", "x1", "pull"), "none")      # git moved on, Doc untouched: push's job
  expect_equal(md_action(e, "g1", "x2", "pull"), "edit")
  expect_equal(md_action(NULL, "g1", NA, "pull"), "missing")
})

test_that("md_files() finds every METHODS.md and keys it provider_dataset", {
  md <- withr::local_tempdir()
  for (d in c("a/x", "cce-lter/poc-pon")) {
    dir.create(file.path(md, d), recursive = TRUE); writeLines("# M", file.path(md, d, "METHODS.md"))
  }
  f <- md_files(md)
  expect_equal(f$dataset_key, c("a_x", "cce-lter_poc-pon"))
  expect_equal(md_files(md, provider = "a")$dataset, "x")
})

test_that("the repository's METHODS.md files are all found", {
  expect_gte(nrow(md_files()), 30)
})
