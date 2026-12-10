Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13705.1796875483971578164
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PL19Irk1;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so500619eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875483; x=1797480283; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YXGbqokbBBP4+00QTUItjhsfVeIDVFEG9DMQXtlnXV0=;
        b=PL19Irk1RvBXMb2wOxCrvm55XXlwRrEMG7Y1F2zErFXZweCGIAZO9s7UH30CO446BK
         AFj1XJFy1QrN3zGzxfrQNjzhHmgKS4LaFLcDRKhZeLI7DNGsX56DuFbRKuBThVmOLQYb
         +VF1LVTfLYbOkz2Do8RXDqckjJoQIH8JCFhktVLVWlm2secOIZ1T4+p1zRKEzhXX/b6B
         yKLuHQHXX4gzdXk/QhAIlStp4LX+s/LUn6xOxcxkOmBZ4KoG40jXBZ/iNOPdjGOia8hv
         FT5/Ie3v46WIZnKkLDsVx77WEai7Yv/5kE2oAzf0+qPwtHgBWM0KnbkkEOgM0/IFP49E
         Uajg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875483; x=1797480283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YXGbqokbBBP4+00QTUItjhsfVeIDVFEG9DMQXtlnXV0=;
        b=hQ6r94E3Ha7i4UIFrRaa12Ali1Vuhm/+sIRhMh8Cf1QgnoVgHJPP0f7gDUer4o9Gj8
         7lfMwcv2j5QXAX01Tq5zrKKgsL7wjgGmSnrJB4hf62myM2utxWFkb8fDmaStYuk3Txn+
         gONwjQa2zRyaWJTUefDUxG199pFInTn+1dKs2VeAojQ3q7RotxABaG0YFNl2ICUY+Zvj
         4OpJsqvTkd8Snxz4MfjlMwMeJH4NhpqS/WDIsKVs88PGh6zNOKaj7GPhJ7LvLOszJY1T
         jiEmCKgDQ7k3U77UoaPeOCmjy36z2kEpzMrJ41WJzR7eR+zASIlVBd0wzFvOsTHyssJb
         ZGZQ==
X-Gm-Message-State: AB4q+uEH4Rv12TNMCQfvppCqrEKMJSe3IJdVnSOAfAsC/M+mSW8EdfGC
	AU1aMiCz6Q6gNDqm0rq4NC3eJOJD97Go5IDRyFXAFO9NBcinzXF5rlxFNV5gOj8h8qjkyQ==
X-Gm-Gg: AZFdTZeBOX0OOpa7px7bcwDQFGhJ+TFWAyg+Xognj4nuZHhDft9hjGSJKn55jIHtSQF
	p9v181j+QZtFmJvbZgiDCEj/DNuDlsamsQglYAade5j0aR9lJPYqaMY0JsfXPaMDDpG6OUi4/oM
	gulP1xVLJkbuX24s5fGacqRl4YE4eBhnHHliYcK/x93p9hkI4qaq0B3y/sfrXZYfCzOOsRfBjnJ
	F7iHCXYz9KYgqC9ILjATOWqrgB2c+GLv6qLX1Kuijya33NiN/ZG5WzESmBC5TJehwwLigDRiOAd
	iUJB0D3Y1kDqpnyyJNpG/VZpvYh2ZEhV2A7LpT8Wze5AcrS95DThaVbgKgwKRBiQF/2UueK+Kun
	7/1gicS58rbcMUBvavN5XfhGJlYgFit40WPZXFyrV3UUVzCBODBYhADaWYwDblKp+peaJ7oiMOo
	HZ8kh0iWDEfOsPuhvLKV3Fv4n9xdahIFEDcXx7ncGos4mAhWYL0l0u4v/IYmx7Ot4pd+vjULbH3
	Y9vjZ0VcmNYC8OLkbA7O6pcR2QhZ8OEpeLkkuzFgtI5MUrWbHF7kv2Ds/wqrleWKqrZKMjC3G6a
	iCt/47AYwYrRi4miSI5NUYUpAQCZ9ZQ9T1Y3BQHceHjAgPB2I6623J5rWl3d/CUUGokE6ELdiJN
	wKYXCbNjRy55NYhB2wmOtvGoCvVddGiA0WhQzebQ2ZoWWx80KmDzta8Q1JycdattS/q/Re6Z0UG
	N2raV2Z8sWhh+tzvBiZ3DnP+IzaR1rZlaviM1oA+bxF69+p2cWntQQB5nZ2UqdWxwaasBm5UJYm
	QvowZaYLydAfLq8QARrmDngf3o11sH5zo+cuj6YUafxwT+8PbeS4sSmGzF8ZkIxY1AhM8Up8Gxo
	q4hd
X-Received: by 2002:a05:7300:ca8:b0:389:c85e:629d with SMTP id 5a478bee46e88-389c85e6633mr3274925eec.38.1796875483125;
        Wed, 09 Dec 2026 20:04:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm18470247eec.27.2026.12.09.20.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 6/9] mongodb: Upgrade 7.0.48 -> 7.0.50
Date: Wed,  9 Dec 2026 20:04:31 -0800
Message-ID: <20261210040434.1701628-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
References: <20261210040434.1701628-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134277
Content-Type: text/plain; charset="utf-8"

Bug fix releases 7.0.49 and 7.0.50 of the 7.0 series.

Upstream now has these fixes, so drop:
- 0001-moduleconfig.py-python-3.12-compatibility.patch (moduleconfig.py
  loads modules with importlib.util)
- 0001-SERVER-77007-MongoDB-fails-to-compile-with-Clang-15-.patch

and trim 0001-SERVER-79426-fix-build-issues-under-clang-15.patch to the
c_node.h, logical_rewriter.cpp and max_diff.cpp parts; the rest is already
in 7.0.50.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...goDB-fails-to-compile-with-Clang-15-.patch | 133 --------------
 ...9426-fix-build-issues-under-clang-15.patch | 173 +-----------------
 ...econfig.py-python-3.12-compatibility.patch |  54 ------
 .../{mongodb_7.0.48.bb => mongodb_7.0.50.bb}  |   4 +-
 4 files changed, 4 insertions(+), 360 deletions(-)
 delete mode 100644 meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-SERVER-77007-MongoDB-fails-to-compile-with-Clang-15-.patch
 delete mode 100644 meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-moduleconfig.py-python-3.12-compatibility.patch
 rename meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/{mongodb_7.0.48.bb => mongodb_7.0.50.bb} (96%)

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-SERVER-77007-MongoDB-fails-to-compile-with-Clang-15-.patch b/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-SERVER-77007-MongoDB-fails-to-compile-with-Clang-15-.patch
deleted file mode 100644
index cf37438c13..0000000000
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-SERVER-77007-MongoDB-fails-to-compile-with-Clang-15-.patch
+++ /dev/null
@@ -1,133 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Colin Stolley <cstolley@gmail.com>
-Date: Thu, 27 Jul 2023 15:55:08 +0000
-Subject: [PATCH] SERVER-77007: MongoDB fails to compile with Clang 15 with
- C++20
-
-Upstream-Status: Backport [https://github.com/mongodb/mongo/commit/688f62c2904a8630acf44298bb040fce787386cf]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- src/mongo/db/exec/document_value/value.cpp        | 12 ++++++------
- src/mongo/db/exec/document_value/value.h          |  2 +-
- src/mongo/db/exec/document_value/value_internal.h | 13 +++++++------
- 3 files changed, 14 insertions(+), 13 deletions(-)
-
-diff --git a/src/mongo/db/exec/document_value/value.cpp b/src/mongo/db/exec/document_value/value.cpp
-index bb78d59a..3c04fc14 100644
---- a/src/mongo/db/exec/document_value/value.cpp
-+++ b/src/mongo/db/exec/document_value/value.cpp
-@@ -136,7 +136,7 @@ void ValueStorage::putDocument(Document&& d) {
-     putRefCountable(std::move(d._storage));
- }
- 
--void ValueStorage::putVector(boost::intrusive_ptr<RCVector>&& vec) {
-+void ValueStorage::putVector(boost::intrusive_ptr<RCVector<Value>>&& vec) {
-     fassert(16485, bool(vec));
-     putRefCountable(std::move(vec));
- }
-@@ -200,7 +200,7 @@ Value::Value(const BSONElement& elem) : _storage(elem.type()) {
-         }
- 
-         case Array: {
--            auto vec = make_intrusive<RCVector>();
-+            auto vec = make_intrusive<RCVector<Value>>();
-             BSONForEach(sub, elem.embeddedObject()) {
-                 vec->vec.push_back(Value(sub));
-             }
-@@ -262,7 +262,7 @@ Value::Value(const BSONElement& elem) : _storage(elem.type()) {
- }
- 
- Value::Value(const BSONArray& arr) : _storage(Array) {
--    auto vec = make_intrusive<RCVector>();
-+    auto vec = make_intrusive<RCVector<Value>>();
-     BSONForEach(sub, arr) {
-         vec->vec.push_back(Value(sub));
-     }
-@@ -270,7 +270,7 @@ Value::Value(const BSONArray& arr) : _storage(Array) {
- }
- 
- Value::Value(const vector<BSONObj>& vec) : _storage(Array) {
--    auto storageVec = make_intrusive<RCVector>();
-+    auto storageVec = make_intrusive<RCVector<Value>>();
-     storageVec->vec.reserve(vec.size());
-     for (auto&& obj : vec) {
-         storageVec->vec.push_back(Value(obj));
-@@ -279,7 +279,7 @@ Value::Value(const vector<BSONObj>& vec) : _storage(Array) {
- }
- 
- Value::Value(const vector<Document>& vec) : _storage(Array) {
--    auto storageVec = make_intrusive<RCVector>();
-+    auto storageVec = make_intrusive<RCVector<Value>>();
-     storageVec->vec.reserve(vec.size());
-     for (auto&& obj : vec) {
-         storageVec->vec.push_back(Value(obj));
-@@ -1171,7 +1171,7 @@ size_t Value::getApproximateSize() const {
- 
-         case Array: {
-             size_t size = sizeof(Value);
--            size += sizeof(RCVector);
-+            size += sizeof(RCVector<Value>);
-             const size_t n = getArray().size();
-             for (size_t i = 0; i < n; ++i) {
-                 size += getArray()[i].getApproximateSize();
-diff --git a/src/mongo/db/exec/document_value/value.h b/src/mongo/db/exec/document_value/value.h
-index e5b92976..6168be9e 100644
---- a/src/mongo/db/exec/document_value/value.h
-+++ b/src/mongo/db/exec/document_value/value.h
-@@ -110,7 +110,7 @@ public:
-     explicit Value(const std::vector<BSONObj>& vec);
-     explicit Value(const std::vector<Document>& vec);
-     explicit Value(std::vector<Value> vec)
--        : _storage(Array, make_intrusive<RCVector>(std::move(vec))) {}
-+        : _storage(Array, make_intrusive<RCVector<Value>>(std::move(vec))) {}
-     explicit Value(const BSONBinData& bd) : _storage(BinData, bd) {}
-     explicit Value(const BSONRegEx& re) : _storage(RegEx, re) {}
-     explicit Value(const BSONCodeWScope& cws) : _storage(CodeWScope, cws) {}
-diff --git a/src/mongo/db/exec/document_value/value_internal.h b/src/mongo/db/exec/document_value/value_internal.h
-index b19af0e7..55477fb8 100644
---- a/src/mongo/db/exec/document_value/value_internal.h
-+++ b/src/mongo/db/exec/document_value/value_internal.h
-@@ -49,11 +49,12 @@ class Value;
- 
- // TODO: a MutableVector, similar to MutableDocument
- /// A heap-allocated reference-counted std::vector
-+template <typename T>
- class RCVector : public RefCountable {
- public:
-     RCVector() {}
--    RCVector(std::vector<Value> v) : vec(std::move(v)) {}
--    std::vector<Value> vec;
-+    RCVector(std::vector<T> v) : vec(std::move(v)) {}
-+    std::vector<T> vec;
- };
- 
- class RCCodeWScope : public RefCountable {
-@@ -128,7 +129,7 @@ public:
-         type = t;
-         putDocument(std::move(d));
-     }
--    ValueStorage(BSONType t, boost::intrusive_ptr<RCVector>&& a) {
-+    ValueStorage(BSONType t, boost::intrusive_ptr<RCVector<Value>>&& a) {
-         zero();
-         type = t;
-         putVector(std::move(a));
-@@ -231,7 +232,7 @@ public:
- 
-     /// These are only to be called during Value construction on an empty Value
-     void putString(StringData s);
--    void putVector(boost::intrusive_ptr<RCVector>&& v);
-+    void putVector(boost::intrusive_ptr<RCVector<Value>>&& v);
-     void putDocument(const Document& d);
-     void putDocument(Document&& d);
-     void putRegEx(const BSONRegEx& re);
-@@ -273,8 +274,8 @@ public:
-     }
- 
-     const std::vector<Value>& getArray() const {
--        dassert(typeid(*genericRCPtr) == typeid(const RCVector));
--        const RCVector* arrayPtr = static_cast<const RCVector*>(genericRCPtr);
-+        dassert(typeid(*genericRCPtr) == typeid(const RCVector<Value>));
-+        const RCVector<Value>* arrayPtr = static_cast<const RCVector<Value>*>(genericRCPtr);
-         return arrayPtr->vec;
-     }
- 
diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-SERVER-79426-fix-build-issues-under-clang-15.patch b/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-SERVER-79426-fix-build-issues-under-clang-15.patch
index d3d6e5b696..7c59edce70 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-SERVER-79426-fix-build-issues-under-clang-15.patch
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-SERVER-79426-fix-build-issues-under-clang-15.patch
@@ -4,16 +4,11 @@ Date: Mon, 31 Jul 2023 16:27:55 +0000
 Subject: [PATCH] SERVER-79426: fix build issues under clang-15.
 
 Upstream-Status: Backport [https://github.com/mongodb/mongo/commit/eb02e5a121019b7dcdc28ebd4ec96e777075141e]
+
+The near.cpp, write_op.h, ssl_types.h and abseil parts are already in 7.0.50.
+
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
- src/mongo/db/cst/c_node.h                     | 59 ++++++++++---------
- src/mongo/db/exec/near.cpp                    | 30 +++++-----
- .../optimizer/cascades/logical_rewriter.cpp   |  2 +-
- src/mongo/db/query/stats/max_diff.cpp         |  2 +-
- src/mongo/s/write_ops/write_op.h              | 52 ++++++++--------
- src/mongo/util/net/ssl_types.h                |  6 +-
- .../dist/absl/hash/internal/low_level_hash.cc |  2 +-
- 7 files changed, 78 insertions(+), 75 deletions(-)
 
 diff --git a/src/mongo/db/cst/c_node.h b/src/mongo/db/cst/c_node.h
 index af77b493..0ac1f8b7 100644
@@ -85,54 +80,6 @@ index af77b493..0ac1f8b7 100644
  
      /*
       * Returns whether this fieldname is the key fieldname representing the _id syntax.
-diff --git a/src/mongo/db/exec/near.cpp b/src/mongo/db/exec/near.cpp
-index 05bc2735..4cb2e558 100644
---- a/src/mongo/db/exec/near.cpp
-+++ b/src/mongo/db/exec/near.cpp
-@@ -42,6 +42,21 @@ namespace mongo {
- using std::unique_ptr;
- using std::vector;
- 
-+/**
-+ * Holds a generic search result with a distance computed in some fashion.
-+ */
-+struct NearStage::SearchResult {
-+    SearchResult(WorkingSetID resultID, double distance) : resultID(resultID), distance(distance) {}
-+
-+    bool operator<(const SearchResult& other) const {
-+        // We want increasing distance, not decreasing, so we reverse the <
-+        return distance > other.distance;
-+    }
-+
-+    WorkingSetID resultID;
-+    double distance;
-+};
-+
- NearStage::NearStage(ExpressionContext* expCtx,
-                      const char* typeName,
-                      StageType type,
-@@ -114,21 +129,6 @@ PlanStage::StageState NearStage::doWork(WorkingSetID* out) {
-     return nextState;
- }
- 
--/**
-- * Holds a generic search result with a distance computed in some fashion.
-- */
--struct NearStage::SearchResult {
--    SearchResult(WorkingSetID resultID, double distance) : resultID(resultID), distance(distance) {}
--
--    bool operator<(const SearchResult& other) const {
--        // We want increasing distance, not decreasing, so we reverse the <
--        return distance > other.distance;
--    }
--
--    WorkingSetID resultID;
--    double distance;
--};
--
- // Set "toReturn" when NEED_YIELD.
- PlanStage::StageState NearStage::bufferNext(WorkingSetID* toReturn) {
-     //
 diff --git a/src/mongo/db/query/optimizer/cascades/logical_rewriter.cpp b/src/mongo/db/query/optimizer/cascades/logical_rewriter.cpp
 index 17052b69..ad68ce61 100644
 --- a/src/mongo/db/query/optimizer/cascades/logical_rewriter.cpp
@@ -159,117 +106,3 @@ index 93b33499..a27d5364 100644
          // We ensure above that the area for the current type bracket is never 0.
          tassert(7299703, str::stream() << "maximum area for type bracket is zero", area != 0.0);
          // Iterate over all values in the current type bracket.
-diff --git a/src/mongo/s/write_ops/write_op.h b/src/mongo/s/write_ops/write_op.h
-index e6f268fc..5df27ddc 100644
---- a/src/mongo/s/write_ops/write_op.h
-+++ b/src/mongo/s/write_ops/write_op.h
-@@ -38,7 +38,7 @@
- namespace mongo {
- 
- struct TargetedWrite;
--struct ChildWriteOp;
-+class WriteOp;
- 
- enum WriteOpState {
-     // Item is ready to be targeted
-@@ -62,6 +62,31 @@ enum WriteOpState {
-     WriteOpState_Unknown
- };
- 
-+/**
-+ * State of a write in-progress (to a single shard) which is one part of a larger write
-+ * operation.
-+ *
-+ * As above, the write op may finish in either a successful (_Completed) or unsuccessful
-+ * (_Error) state.
-+ */
-+struct ChildWriteOp {
-+    ChildWriteOp(WriteOp* const parent) : parentOp(parent) {}
-+
-+    const WriteOp* const parentOp;
-+
-+    WriteOpState state{WriteOpState_Ready};
-+
-+    // non-zero when state == _Pending
-+    // Not owned here but tracked for reporting
-+    TargetedWrite* pendingWrite{nullptr};
-+
-+    // filled when state > _Pending
-+    std::unique_ptr<ShardEndpoint> endpoint;
-+
-+    // filled when state == _Error or (optionally) when state == _Cancelled
-+    boost::optional<write_ops::WriteError> error;
-+};
-+
- /**
-  * State of a single write item in-progress from a client request.
-  *
-@@ -183,31 +208,6 @@ private:
-     // stores the shards where this write operation succeeded
-     absl::flat_hash_set<ShardId> _successfulShardSet;
- };
--/**
-- * State of a write in-progress (to a single shard) which is one part of a larger write
-- * operation.
-- *
-- * As above, the write op may finish in either a successful (_Completed) or unsuccessful
-- * (_Error) state.
-- */
--struct ChildWriteOp {
--    ChildWriteOp(WriteOp* const parent) : parentOp(parent) {}
--
--    const WriteOp* const parentOp;
--
--    WriteOpState state{WriteOpState_Ready};
--
--    // non-zero when state == _Pending
--    // Not owned here but tracked for reporting
--    TargetedWrite* pendingWrite{nullptr};
--
--    // filled when state > _Pending
--    std::unique_ptr<ShardEndpoint> endpoint;
--
--    // filled when state == _Error or (optionally) when state == _Cancelled
--    boost::optional<write_ops::WriteError> error;
--};
--
- // First value is write item index in the batch, second value is child write op index
- typedef std::pair<int, int> WriteOpRef;
- 
-diff --git a/src/mongo/util/net/ssl_types.h b/src/mongo/util/net/ssl_types.h
-index bb65d271..284e07dd 100644
---- a/src/mongo/util/net/ssl_types.h
-+++ b/src/mongo/util/net/ssl_types.h
-@@ -61,6 +61,9 @@ public:
-         auto equalityLens() const {
-             return std::tie(oid, type, value);
-         }
-+        bool operator==(const Entry& rhs) const {
-+            return this->equalityLens() == rhs.equalityLens();
-+        }
-     };
- 
-     SSLX509Name() = default;
-@@ -110,9 +113,6 @@ private:
- };
- 
- std::ostream& operator<<(std::ostream&, const SSLX509Name&);
--inline bool operator==(const SSLX509Name::Entry& lhs, const SSLX509Name::Entry& rhs) {
--    return lhs.equalityLens() == rhs.equalityLens();
--}
- inline bool operator<(const SSLX509Name::Entry& lhs, const SSLX509Name::Entry& rhs) {
-     return lhs.equalityLens() < rhs.equalityLens();
- }
-diff --git a/src/third_party/abseil-cpp/dist/absl/hash/internal/low_level_hash.cc b/src/third_party/abseil-cpp/dist/absl/hash/internal/low_level_hash.cc
-index 6f9cb9c7..d288f3ec 100644
---- a/src/third_party/abseil-cpp/dist/absl/hash/internal/low_level_hash.cc
-+++ b/src/third_party/abseil-cpp/dist/absl/hash/internal/low_level_hash.cc
-@@ -40,7 +40,7 @@ static uint64_t Mix(uint64_t v0, uint64_t v1) {
- }
- 
- uint64_t LowLevelHash(const void* data, size_t len, uint64_t seed,
--                      const uint64_t salt[]) {
-+                      const uint64_t salt[5]) {
-   const uint8_t* ptr = static_cast<const uint8_t*>(data);
-   uint64_t starting_length = static_cast<uint64_t>(len);
-   uint64_t current_state = seed ^ salt[0];
diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-moduleconfig.py-python-3.12-compatibility.patch b/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-moduleconfig.py-python-3.12-compatibility.patch
deleted file mode 100644
index 6407d19bd0..0000000000
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb/0001-moduleconfig.py-python-3.12-compatibility.patch
+++ /dev/null
@@ -1,54 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Awais B <awais.b@rufilla.com>
-Date: Tue, 4 Mar 2025 11:27:10 +0000
-Subject: [PATCH] moduleconfig.py: python 3.12 compatibility
-
-The imp module was deprecated in python 3.4 and is dropped
-with python 3.12. We now need to use importlib for the
-purpose of manipulating/loading modules.
-
-Upstream-Status: Pending
-Signed-off-by: Awais B <awais.b@rufilla.com>
----
- buildscripts/moduleconfig.py | 21 ++++++++++++++-------
- 1 file changed, 14 insertions(+), 7 deletions(-)
-
-diff --git a/buildscripts/moduleconfig.py b/buildscripts/moduleconfig.py
-index 3076e22b..22de3380 100644
---- a/buildscripts/moduleconfig.py
-+++ b/buildscripts/moduleconfig.py
-@@ -27,7 +27,8 @@ MongoDB SConscript files do.
- __all__ = ('discover_modules', 'discover_module_directories', 'configure_modules',
-            'register_module_test')  # pylint: disable=undefined-all-variable
- 
--import imp
-+import importlib
-+import sys
- import inspect
- import os
- 
-@@ -70,12 +71,18 @@ def discover_modules(module_root, allowed_modules):
-             print("adding module: %s" % (name))
-             fp = open(build_py, "r")
-             try:
--                module = imp.load_module("module_" + name, fp, build_py,
--                                         (".py", "r", imp.PY_SOURCE))
--                if getattr(module, "name", None) is None:
--                    module.name = name
--                found_modules.append(module)
--                found_module_names.append(name)
-+                module_name = "module_" + name
-+                module_spec = importlib.util.spec_from_file_location(module_name, build_py)
-+
-+                if module_spec is not None:
-+                    module = importlib.util.module_from_spec(module_spec)
-+                    sys.modules[module_name] = module
-+                    module_spec.loader.exec_module(module)
-+
-+                    if not hasattr(module, "name"):
-+                        module.name = name
-+                    found_modules.append(module)
-+                    found_module_names.append(name)
-             finally:
-                 fp.close()
-         except (FileNotFoundError, IOError):
diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb_7.0.48.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb_7.0.50.bb
similarity index 96%
rename from meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb_7.0.48.bb
rename to meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb_7.0.50.bb
index 7769bb83b1..3f6b407483 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb_7.0.48.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-dbs/mongodb/mongodb_7.0.50.bb
@@ -11,9 +11,8 @@ DEPENDS = "openssl zlib curl \
 
 inherit siteinfo python3native systemd useradd
 
-SRCREV = "1fd1fee93dc835b17751f55e5ddaf193d14496d9"
+SRCREV = "5204e0a2d4aeee64198d1d4bd3d3aa75a5da0ef8"
 SRC_URI = "git://github.com/mongodb/mongo.git;branch=v${PV};protocol=https;tag=r${PV} \
-           file://0001-moduleconfig.py-python-3.12-compatibility.patch \
            file://0001-Use-packaging-instead-of-pkg_resources-for-version-p.patch \
            file://0001-distsrc-Use-shutil.which-instead-of-distutils.patch \
            file://disable_runtime_check.patch \
@@ -26,7 +25,6 @@ SRC_URI = "git://github.com/mongodb/mongo.git;branch=v${PV};protocol=https;tag=r
            file://0001-The-std-lib-unary-binary_function-base-classes-are-d.patch \
            file://0004-ssl-Fix-build-with-OpenSSL-4.patch \
            file://0001-SERVER-79426-fix-build-issues-under-clang-15.patch \
-           file://0001-SERVER-77007-MongoDB-fails-to-compile-with-Clang-15-.patch \
            file://0005-sbe-Add-default-constructors-to-RowEq-and-RowHasher.patch \
            file://0006-pcre-Fix-build-with-PCRE2-10.49.patch \
            file://0007-SConstruct-Honor-js-engine-none.patch \
