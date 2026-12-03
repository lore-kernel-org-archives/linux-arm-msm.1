Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306497;
	b=DfmbEcf6pK3hfFKpUlZxYvxuidF+uNKonJWCQBq4LHQju/zavJ+7a9DizrOuJsHss03+
	 WL9IwDxt6YX2lrkQ70T5idfDi4LgG+78pwQk3CvMpLr1Xlh7bAq43wAdQ1ORwgmzy9Lrl
	 OsF/dhBgYRF6TSu2ueQiLQF0UfmFcrYSFtEZBR5UdvKy7HCf+T8GVTz2YuuEaXwY20C69
	 /v72ZxDomvjomLr5NuuhGMIsXH/La6Edu+vcY+sfz1Fcrzwn7XV17Dqtz593nh/lQoFvm
	 KH6024T8HFbhaVywn+aEUJ0ROuKvLqDpJ0qIWR51TKpPIA82abo2h72eWld0QqN6BuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306497;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4e1MlKAyYsrLW1xaL51ZTmERc17Btp84/T0SvQteozs=;
	b=0yHeDF9y08enNMnMcN2PWRC5tfLkJmiutwJi2I8IImoIluKZ9TdQetdnX3x6aM65YtXF
	 mky3xnyGRDEakE8UDTWNElN/AjzDqi73+xu2Ynxnc41KKGTE59SZ+uqmN81a18++R8z/H
	 xM7oQ5DzmtVwrmv1wtgK+X1YIEc1K7sPL5xbVGnZE3lCvjuVsVS/HLvoX6djzl4hGSi8O
	 SbVKkgta4HM/ZvYoCvB6TnFYZk14yVorMFXi07cVpK9YoP2qGJoQq27kRU4XKyX017zxF
	 +mMD89VbqfNl9XkWbnfOEnPxw0s9rA1YdU/106ZG5QH4iXgBmUPgRIyO+191O0JA3Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Aue5UxGg;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADA6606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ADA6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Aue5UxGg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=4e1MlKAyYsrLW1xaL51ZTmERc17Btp84/T0SvQteozs=;
	t=1796306496; x=2111666496; b=Aue5UxGgOq5SnF4zQaEUcdQxq/zs6xXmNnn37WCWSeAHDRA
	w/MpSOXHysPFtHgqflMoe/BnOr4CfJXpeCiKSDRvFo3N826Nfg4c6gAoLdZUrNozk8tMnjhy3HjRi
	W1/VxbS+trgBYGAIrmlCKNeWI9dMH0BhvECe4LBoevH/VbUlgQEr5rwLjqLK+QTB+ztNZqG1u2/Qr
	ANS5wOFULsQykSC36ioL7sfQ1psqqaA2DcA09DMC1FCyeh/s1LJE4VnlfQJWJ1ZlQB8zSclxpvSW7
	Wm7rvG5F0TMIIq/U8nCufUTfl7GpTsVrliULU6MeKi+c6+Ap+VEPDvHNyY/oFyNw==;
Received: from [81.79.79.1] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xZ7NO-00000001fX1-3U3M;
	Thu, 03 Dec 2026 15:01:34 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org
Subject: [PATCH v2 04/10] drm/msm: Check drm_sched_entity_init() return value
Date: Thu,  3 Dec 2026 14:01:22 +0000
Message-ID: <20261203140128.6813-5-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
References: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Start checking drm_sched_entity_init() return value in preparation of
making that API a bit stricter.

No functional change intended as the failure path should never trigger in
this driver given drm_sched_init() happens before and it's failure is
always fatal.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: freedreno@lists.freedesktop.org
---
Compile tested only.
---
 drivers/gpu/drm/msm/msm_submitqueue.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
index 8d550d281704..16852cf0c081 100644
--- a/drivers/gpu/drm/msm/msm_submitqueue.c
+++ b/drivers/gpu/drm/msm/msm_submitqueue.c
@@ -227,8 +227,13 @@ int msm_submitqueue_create(struct drm_device *drm, struct msm_context *ctx,
 
 		queue->entity = &queue->_vm_bind_entity[0];
 
-		drm_sched_entity_init(queue->entity, DRM_SCHED_PRIORITY_KERNEL,
-				      &sched, 1, NULL);
+		ret = drm_sched_entity_init(queue->entity,
+					    DRM_SCHED_PRIORITY_KERNEL,
+					    &sched, 1, NULL);
+		if (ret) {
+			kfree(queue);
+			return ret;
+		}
 	} else {
 		queue->ring_nr = ring_nr;
 
-- 
2.56.0

