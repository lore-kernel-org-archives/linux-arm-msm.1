Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010796;
	b=OIGJyLlt2Mlrzk1xgwt1DipFNwLHcjWxh1clp/+Ue9EhXVxYA1d1OWYxlQmHd+erzzYi
	 0RNuNblLe9VbVFp1Tt6xKa8LVuHpzs2syuyYaHLYtF6yZvgpUowAzd8wU/STSgABZ5XdR
	 +blEm9N1iA8HTpDR0YmYMbA0s612feA2DdxHFvoANB7Ilr00PVuV1MhHmgKZJaZ58hqlX
	 DiUL1ebgbYjq6TVn/zN8CDqgrwPYtzi0jnxOfbuTZD/yTR6i1fhHeOXXiAlwLAonP+cwT
	 gMoVWS+l3R+XjMZuBIWUe0wfY9S3fm5cimmpiTDvYj4HjdjgdQlC2hK21Ack/qYq2oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5wLwRqXtk=;
	b=GMq57cbWky8CZXmlepFKdSpmPIRabubJ3c+jemfdgP/tNj3zV5Xal2Lh8qPFDWKBogJn
	 +BGnHC7yMn8+Q3Y4hS5ZtGcbMBZe/1GAMYRLKMeXEmBUWRCTBXRTYfApzKzy2c3LBTleT
	 dtP/ew64bS300n4t97L/SuJbK/L5cCBHOvDKsE16jeFvkEkVOzRcEBG5xSsc5AH+Ash1l
	 1tJuEHSJz4y5tUhHlShV3Zm+EJKcMLWhg+gduhjWFJyv66NBPwcratut1yuUSyxaJmtXO
	 87lhFxqd8a9tSoRY6h3G4+y1Rg1reqFWFNdqOp2nfjGthAfDxD2/b8RxX9xEleY3ZCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekkH3Edg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDRNUO4M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4ED606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4ED606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekkH3Edg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDRNUO4M
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0kpqq1239827
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:53:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5
	wLwRqXtk=; b=ekkH3EdgV8jy4rd6VekMLKsq4Jt02Gu8nvRi9l6MUnrBcS8Ce+S
	TswQ7O1b8OTW5rywxLZYZLLdgi6hDiXCgBYTXRSFMLBtQ1HTEoc8T7H4DeuKnmUV
	CrwTPoySjiZLI3ZrRfNAAL5cZe3c8XKj5684U7WuWhcb8wH36S3Hryiqm4vDxE1k
	Y3IxwuUPOXDs69cyuh+JS7qExsJKwezL9+wXs6sEr00hU2fB6Yk2gERC/ZoDYtZP
	93JJyEUYm848hX/35NaXQsaCHrJTzWMmISnkGo6XZ0ThM3VGlC42ngrS1dXeYSVi
	jP8yCeTP3wq72/6ndp0NJwDhvUcEvwwYHwQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u4h13-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:53:14 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso8438948a91.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 19:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796010794; x=1796615594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5wLwRqXtk=;
        b=jDRNUO4MJVlkuBuLHV2qBQY6dJ4pz1mPLt1rIoz5f+fOUKK466ld7Tf8nMsQmA7ZGV
         qC5BAZ8aDybpvr7GCxwEbaJi8IP6Nin/UvqNHC8CYVq+54qoHOhFJIf3ZR2G1lBNWLdj
         wQtd+8AhlmJqbM+VF1kktuf51GoHtgW93vwyzBDzWchFc/XaEIzbRgMuQj3EvEfKs0Vj
         0qWxUR3fPyS1mE5d2e1OFg/u7ejZTpUaD+6EaQ6PyIFLNiUS5VhJyVXRSBgV3uwtv6DN
         Ilm+JDFDhgm38bSXGbX5iXBiPpkYONUY4AmhsOpXQdfxXoxaMvtgQtEy/gG+B23MdQvd
         89Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010794; x=1796615594;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5wLwRqXtk=;
        b=FLhocvsXGZpEtdkhfweqC/BB6jjiwqnZBvH1g1q+wVchYBuvuNGpg9cMJAlvMETixE
         832xraf0BWm1A99fZpIbSqgs8dfn9eSjOGp8xRgq6iGzFfjdu/Zs1cxhkKeSBC/AQCeU
         XxVxe4tiSWvQp7tab41nzkyQ57qQ3hj4xViwe3kWvaV4ZaRHQ0h1csqCyzu+RuHX0Ki6
         Q8x/loYra/4V1vcMvbAtGrGiJBpJwJgfpqxHfNtG/1lgKdRq2m3w0JB3CN/F3iSj/tx6
         7opuMmKGeu2eP9nb7uCUW9nwl2pKoWSjCLlPkMHBlePDsDfmXJ00lic/Co22a7T8X7QS
         uKRw==
X-Forwarded-Encrypted: i=1; AL+hErEFwr/sUtoPZM/+TYkodSvbL1AGw4VH0JXYieesnsaWbhHAoEPFqqnzK1Wt8VDd+EkvUi6hM6LFuO30FjLD@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZCSBx4K+M2gqXD6PY2Y6Df9l4RPl1vXlAe8+wsJuS1CQai6GB
	lL3379NQJFeF2zIoKMlDDzWP9M/J12nw7jnDMqA3WBJ8RCYqZ0QlOh4x52yOOhmwqYMyB92g6g8
	1FNM2Y6o2RZSqrgxgTGxym+2veY0YLdYyyVBTOY9QATcrLJPehxylBgVUoztpZIvF7Ora
X-Gm-Gg: AZFdTZdECORsG+IAgZx7Fa4roMgtUkfB0NWHImpcFt3i+CRtNgAcJ32ZUPjotl4HTku
	5qxFhCr6hun3nDfVrbJZAUyyRuKJj63GXK7hR9zxcjS17fP/Hx0JVBl6nuRwK5QrXzXyTA29zjG
	feIY/em9QUun2XcTJ7bvCMDptO2Bm5AMdoD9c0PXQ1/+z60WeN9buh1IskK3l5FltVogOA1M2so
	ravR2GAM+h5fy6wBAdbD338um1tGGeal2uHKPLwDVQcuXdHPQAqi/qYhregjRmst5a8EaBnLQxM
	0Wul9CcNA1oPpV6BHy0Ej48Pufck5yD7GM7zvEDHg8Sh4pbxlRCiChjSqKO0tX9rFB/JHFYPHeh
	PUuxB/IyErHjonKD8QfSXpvC6yfIyZCTEp38xK0VvQEEVvYRPs1/9t9BUZzhaK2AGMrU/gwWu38
	Xwrtrt69KHWEnfCPHvDUYf69azDwzxYt31Pijb
X-Received: by 2002:a17:90b:2701:b0:3b4:1bf1:9873 with SMTP id 98e67ed59e1d1-3b41c8dd1b8mr30709115a91.19.1796010793539;
        Sun, 29 Nov 2026 19:53:13 -0800 (PST)
X-Received: by 2002:a17:90b:2701:b0:3b4:1bf1:9873 with SMTP id 98e67ed59e1d1-3b41c8dd1b8mr30709104a91.19.1796010793099;
        Sun, 29 Nov 2026 19:53:13 -0800 (PST)
Received: from ap-kernel-sh04-lnx.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b776a14sm23430972a91.2.2026.11.29.19.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:53:12 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] misc: fastrpc: fix self-deadlock in fastrpc_notify_users()
Date: Mon, 30 Nov 2026 11:52:46 +0800
Message-ID: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxNSBTYWx0ZWRfX2El7bEilx/PN
 iBzhS1H+WbM51GTkfcWqcjMVsgWolku7RnxdE9yKkT4kc6RsldK3DyQ/v/YLeSoBBNq1n5Ge/AE
 d8Q/g3Bt+bBDA9P+6bQpjSyJE2U3FPswDLraolI4I1/i5hNGEAlb2Mt4XhZlSWkNff3QtJ7dzFm
 d0O/gukwrPBuBuXA7Z4jGFhfANG5h24FqQ72qml5ky7U3pLvdBWfsYFKbcrVeCKaGroBCMGRIrG
 h6YqsVx0z/s4CbwwmnrHSsYTT5TxuiabXNPe1SduDp3a3mFJcnni4l7GyYoGL3BlCPAtWOV4MvZ
 vswavmyPh16bZ/OQj2veelZ25xFqdzkJzLbxAL7WLi7ZAHTgJz8q9O7wyZG15lbqs5NsGXoj++W
 ygv0uFqWpBND6Ii2Jl5sXLYMNIDmZF4JwVmqc1q9p8+0e9cGEo0NluyuunwycbfLORKqfm41gBF
 vjdrPPDe19JsK3l9Cow==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0cf32a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=NKB5VaQWgBQ8oi6KwrwA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxNSBTYWx0ZWRfXyfQbQqbHUgDh
 HkNNkOhoeyBLVqK5VeKppedq3mkcQaubD7AiiBJb17Zv/oSgYjegdqZacP68fGHAS9l0n7kQQVb
 /oGiKcQHp/ShEE5s+SvzccofHCfMzCA=
X-Proofpoint-GUID: gHdPybkuAV2cYIQ2qghsXPhIYRPvV8VJ
X-Proofpoint-ORIG-GUID: gHdPybkuAV2cYIQ2qghsXPhIYRPvV8VJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300015

fastrpc_notify_users() holds user->lock while it walks the pending and
interrupted lists, and calls fastrpc_context_schedule_put_work() for
each context. That helper takes ctx->fl->lock, which is the same lock,
so the CPU spins on a lock it already holds. Since the caller,
fastrpc_rpmsg_remove(), also holds cctx->lock with interrupts disabled,
the CPU is stuck with IRQs off. Any invoker woken by the preceding
complete() then spins on fl->lock as well.

This is hit on every remoteproc stop of a DSP with an active fastrpc
user, e.g. on Nord Ride:

  echo stop > /sys/class/remoteproc/remoteproc1/state
  rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
  ...
  Call trace:
   queued_spin_lock_slowpath+0x248/0x340 (P)
   fastrpc_internal_invoke+0xa8c/0x13e0 [fastrpc]
   fastrpc_device_ioctl+0x6e8/0x10c0 [fastrpc]

Add __fastrpc_context_schedule_put_work() for callers that already
hold fl->lock, and use it in fastrpc_notify_users().

Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 5375847d8c9a..be183e55faa1 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -661,18 +661,24 @@ static void fastrpc_context_put_wq(struct work_struct *work)
 	fastrpc_context_put(ctx);
 }
 
+/* Caller must hold ctx->fl->lock. */
+static void __fastrpc_context_schedule_put_work(struct fastrpc_invoke_ctx *ctx)
+{
+	lockdep_assert_held(&ctx->fl->lock);
+
+	if (ctx->put_work_scheduled)
+		return;
+
+	ctx->put_work_scheduled = true;
+	schedule_work(&ctx->put_work);
+}
+
 /* Schedules put_work at most once per ctx; racing callers may both try. */
 static void fastrpc_context_schedule_put_work(struct fastrpc_invoke_ctx *ctx)
 {
-	bool do_schedule;
-
 	spin_lock(&ctx->fl->lock);
-	do_schedule = !ctx->put_work_scheduled;
-	ctx->put_work_scheduled = true;
+	__fastrpc_context_schedule_put_work(ctx);
 	spin_unlock(&ctx->fl->lock);
-
-	if (do_schedule)
-		schedule_work(&ctx->put_work);
 }
 
 /* References held by ctx are left intact; only list membership changes. */
@@ -2808,7 +2814,7 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 	list_for_each_entry(ctx, &user->pending, node) {
 		ctx->retval = -EPIPE;
 		complete(&ctx->work);
-		fastrpc_context_schedule_put_work(ctx);
+		__fastrpc_context_schedule_put_work(ctx);
 	}
 	/*
 	 * Invoker ref for a parked context is released by fastrpc_user_free()
@@ -2817,7 +2823,7 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 	list_for_each_entry(ctx, &user->interrupted, node) {
 		ctx->retval = -EPIPE;
 		complete(&ctx->work);
-		fastrpc_context_schedule_put_work(ctx);
+		__fastrpc_context_schedule_put_work(ctx);
 	}
 	spin_unlock(&user->lock);
 }
-- 
2.43.0

