Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833451;
	b=vFdGpH+lPh9OqtnUyFYjStLBiXWwjMluRNrPP9W8066ZCrT9kkfYg+Kvnnlvy1y73qwm
	 jlQf/jVbBp9dMV5wKiZsZ2zlPXtk/4aCUaw3oijLo+CwdHnTpUeWlwe/RJATq13NXuMSW
	 /jQs00stJmPw2FE5wqUf0DetlMWigTaPhiucOdkTGxLpdlNKWrkHnO+JYI+ZXwrML/pZ7
	 ZuyrMotoMqyVYhfxiFg7ippnTPr8rdNe1zSgNGtLIZ6dBpAhmo1EMbu7NqN6NFn4EeTBl
	 2aOaDwgNu/VpeEJk1KVHvrEwnA5I++puF9GKBq0vBKE61dgJVf7Cpwqrs2f5ZvvVcuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MDIGrUfdBHv+iOi4+S7/l6exkGFBuFJxG4Ri8BxXBQk=;
	b=4H3SHo9VdOXxSBhZc/qJA+q39Z0fNsvr03misGYcfrVgIrqrgkPUcem9KqJt4vHW56V+
	 dh+7qPmFpMAjJZR4A7jPaMDsYv600pU85dnp7kuZzDgVBbch44zzBUEfSwCpgWM7sQnJF
	 Z7mDZAoF60twOrgRZqW1A1/CeRySk3gxw08SBxOUbIRqW0P2/MNWCEAo/sm3NU3HWmEU6
	 z1JO5Q+OlRO+XnNYFKiDxXl3QmQ2NvrAil+RRnszYZC4nn1qnn8wihv9X4lbJfOTS1VPL
	 ZfzEzhjf6xC//51WX71zVHHH6CG8qZWnv2Y2qNphtoI+WQt7drJKkcN0qw8pkASehWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T2Eiv/fY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXnmO6ma;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB80606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 16:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB80606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2Eiv/fY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXnmO6ma
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FjV1j2567478
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 16:24:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MDIGrUfdBHv+iOi4+S7/l6
	exkGFBuFJxG4Ri8BxXBQk=; b=T2Eiv/fYw7ynYAFjkXjWj6yt0TRag0uLnmjnPz
	dWDzP2VpqY9RTXZ3pNGIILubSY/GKGAN9BNc5AGvABq4S9u7u0XZcOUbXHua1rmb
	ScZByRfdFK+d3IU1ANBvfN4p1Qd+ygDrK6yXjPTf/f+fwHbAo6NzKwbjQnINQ3mh
	LYIlsNHdqWiNTXj1qstNuYWd34fRYfApFA8Mea8qvB20xF9GycNvvSjsBw2m1Z5k
	WwLF6MMTBB8VVcZw1JnBE5wBVArvq6F2Zdv74oN272RK06081o+/rfYrmT+T1L66
	gCEPThdNtq0/R31sJ5NfdPDZmPZFQ4iSOeTHCf198tiJAUeA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererce5n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 16:24:09 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so600686a12.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833449; x=1797438249; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MDIGrUfdBHv+iOi4+S7/l6exkGFBuFJxG4Ri8BxXBQk=;
        b=XXnmO6maCC1b+F9BNW9/SvjagkvKmPnTLpqY7PSBX3LTPm+ZwPl6rdzqVLaPRlwcPv
         WvAimx4adRSJ/qM7/tcOehVSW21O/aBrG8NKnHWug2cj54T7DBB6DPQqxDacrXZQF+yk
         xdV1yq2SCpEO+33w0/OVald/pFFzC9F5iF2NQ5uBsxSW/7mo4jY2QqT537rrWT4jRZN+
         QxRtfX+1E+WBbVtfkA8xq44eFev3n6CTUmUZzN6dhV09syBPXXa74/QaHILIjksYF4R2
         Uymh9S5vUaBG7Hn1A1OuvWVahcaYzTVlpyI/qrUbEVis48sFYIWGhmxiwI1t1jLCA+Am
         t18Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833449; x=1797438249;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MDIGrUfdBHv+iOi4+S7/l6exkGFBuFJxG4Ri8BxXBQk=;
        b=GEPgFXXtQodfZZj14M/c8VBQ3hXgQSeTm0rJyPnrYdugyw7J2nd5Duk6LPDbfKcxXC
         zCail+tG5ACJ1dU/kA/+wW7cyHvCpY3seYx9qTn3On6nQ2hNYT5zcqXfN2AVI/JIC36V
         YnO5THyFzmuodEv7hr4SQjibsl1mlfjXn/ir/2nt9ArNwGKaU85fUlaHYxTBGtEGfzcS
         TYZVr+RgxgsRtw6ZW/YP1VaVZaKRmXGmhixscRXPNAMKuv5YnG9fNQUrgmJ1YNL1Vtpm
         aNohcxq2XGKxFV2u5diKOYdvmVq8c1ld7C36Gn8KKSr3BgKsNb35+Wr1/w6tDZLEJV3X
         wgng==
X-Forwarded-Encrypted: i=1; AL+hErGzlNrlOvMApIOAv1ZSSbf1xBgnYxj7Yu2UfrYa5FyReHQDgKFYx7cEYd+CNDc7SI9g9aaqm5ptTBC1w8Bj@vger.kernel.org
X-Gm-Message-State: AB4q+uFcwlw/bjtDBfvNG5kO4Xbv8wjMawv1GoMQ/atCIdbwaueK7mzb
	tVgu4UMnKqxvgwN9nqqnNeNgDfA/3w+vxpdbr7aVzVYcWe/IsYipMqow6bDqX5nW5h3jOpn+FYg
	k0qz6HVoSNCABlaf/3XqAO/3ZHSizDHzwiIVpJypYmHqTgadfsiWOZbl8/0zOpeXO+4Zr
X-Gm-Gg: AZFdTZf1HO8+xbHFTTMjh45x9WH+rBPWTJX9wbafgTEXxoejQ/ALFqWXDLMZIPV/gRV
	wJb5qSVwsRUpars44uK9fRUwaJ0cWphYJCjuEH3DlNPOeTKdnIV2XLp6XoPKKqC3pET9M2mfiBi
	PmyzzAFeJ5fNRjtJzk9Bbg44lXum8W6iB0QOFBYYUFHiEcWCZzPFIi35Q3KvwNmrDeCymtbY+q2
	AE/iy7eiEhykJvnE3qrWWNjLan7wPfML7MCV60aQtPTXwYEUjeJKQmaD8dgokHaBMSlRTJNzgvk
	HFcWMA80H4WfUXisIi3AFxLtj54jMBd1klvhrm7nI4drkUxRWiBQFKsguMZL4QthaXASissb22n
	M5pDn6oRoEOOOLFZCEXLEEkFTaeZ7qCOsAPHnMXom+/eqNzr3/Suth8Atj0KuQXXet9yraS02ve
	3aXLdlG8WsfRKYIcQk2PH83bazXeCwGVebiLPgip7zl41d0A==
X-Received: by 2002:a17:90a:d647:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b86f396b6dmr3892601a91.66.1796833449257;
        Wed, 09 Dec 2026 08:24:09 -0800 (PST)
X-Received: by 2002:a17:90a:d647:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b86f396b6dmr3892571a91.66.1796833448656;
        Wed, 09 Dec 2026 08:24:08 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884c7a8efsm2707882a91.10.2026.12.09.08.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:24:08 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 00:23:39 +0800
Subject: [PATCH] crypto: qce: Preserve negative destination SG errors
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-qce-sg-errno-v1-1-5e3118ec410d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAIuAGWsC/zXOQQqDMBCF4atI1h0aQ2tpr1JcxORVs2iiMyqCe
 PdGscsf3nzMqgQcIOpVrIoxBwkp5igvhXKdjS0o+NzKaFOVRj9pcCBpCcwxEW7O6+puHmicyic
 94xOWg3vXuRsroIZtdN2OuOSxXHdh6mVk2C8di9nQ3z8VxjDlX8aT2rYf1Hu6cakAAAA=
X-Change-ID: 20261209-qce-sg-errno-e4cd06527ebc
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
        LABBE Corentin <clabbe.montjoie@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org, Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796833445; l=2898;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=x1V5Cplgk6oM54584rAoHfzRqOxdGuU7nXYJ1b/zeUY=;
 b=Ep2x8s3RloSsn/UCyKPs+Vvm7+ry4NwRzCzthfHj1r4h3xiymQixaC2Djqw4sgBrlL3g5tp3M
 jphQNUr9RjUCBFtH/+kgFOj2vubd9VVhqRWRUifyrXrTEFn7FawYBjp
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfXx0xknvHwwt1P
 yyANsrA3wDWiRD73UccH2vdVnLr4inZoC0hjLSUsA0vzYGFQ1HeIYBHEzb+Hdr/9ljcfPDayz+D
 Wo7zl4S9IlXpJlPEOcsk8MMp1r6gpSFBclkGunxK0bMrKSGPQ9xJmIRxIs7LFGcPQV2ykb5V4ra
 tGz663VJ6+xtiwypuHb7EsZjiccMve4psSWhEM2cORMFjiIsNQTcvzmXNtSjinMKwy1fEVLbKE+
 dPLn42423ABISOD6ZdTi25HhmQ0pA1UDIyXiVRw8le8lPO6hbKaMv1NGaO55hV1Mfbc17Y9eUMK
 uNVUJut5+7zew1VBpmofmvlLeNGeF10IK8wvapXWDkIKNE9RZFxYQMxF000WVUuKy51tnQapk4A
 a7T2QI3g/VqgxAMsa9xuSw3tjXkfyGomvNHQLmSA0CnzxW7KFErtNopzwbAIoiz70gb/81wQLWR
 EZaAicB1KdjlQuTxWgg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX2bHyNnQ29/Hs
 8YXwlqau37THCsbtzggmwzWTX6mYhtN+YishzQvacqQGb0BeO9rwvBrgsR9eZESVoIRVwQzh0BC
 /NkGEdE8CKixLRBjYf8JLRJbHI0wmPU=
X-Proofpoint-ORIG-GUID: kSLFcBHRqqke3Gf2MQz3ol0r982DDoVO
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b1980aa cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JFnM3iXa2wOsvS8eYykA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: kSLFcBHRqqke3Gf2MQz3ol0r982DDoVO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

sg_nents_for_len() returns -EINVAL when the destination scatterlist
cannot cover req->cryptlen. The skcipher request handler negates this
negative value and returns +EINVAL to its asynchronous caller instead
of reporting a failed request.

Return the negative error unchanged, as the source-list check already
does. This fixes the internal completion status for a short destination;
normal selftest vectors do not exercise this error path.

Prepared with assistance from OpenAI Codex.

Fixes: 4fa9948ca5bf ("crypto: qce - check return value of sg_nents_for_len")
Link: https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/
Cc: stable@vger.kernel.org # v4.5+
Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
This fixes a pre-existing error path noticed by Sashiko while reviewing
the QCE skcipher DMA-bound patch. When the destination scatterlist does
not cover req->cryptlen, sg_nents_for_len() returns -EINVAL. Negating
that value in the request handler changes the failure into +EINVAL.
Return the error unchanged, as the source coverage check already does.

The error was introduced by 4fa9948ca5bf, first released in v4.5. The
patch includes the corresponding Fixes tag and a stable Cc. It applies
directly to next-20261208, 9506959bd8b3.

Testing:
- Tested on Kaanapali MTP (SM8850 revision 2.0). Probe observed internal
  completion statuses of -22 with the fix and +22 without it. The public
  entry returned -22 in both experiments.
- The standalone patch builds with W=1 on next-20261208 without
  compiler warnings or errors. Checkpatch --strict passes.
- The normal full-selftest vectors passed with and without this error
  path correction, so it is submitted independently of those fixes.

Review report:
https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/

OpenAI Codex assisted with the history check, source/error-path review
and message preparation. The prompts requested a standalone correction
of the reviewed errno defect with accurate provenance and testing
claims. Hardware testing was performed by the submitter.
---
 drivers/crypto/qce/skcipher.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
index 79f764429edc469a4f06319b0113afefc96a5ae1..7e09ef011c1b73d4acf8dfa1affa1b9e55d8263d 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -94,7 +94,7 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	}
 	if (rctx->dst_nents < 0) {
 		dev_err(qce->dev, "Invalid numbers of dst SG.\n");
-		return -rctx->dst_nents;
+		return rctx->dst_nents;
 	}
 
 	rctx->dst_nents += 1;

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-qce-sg-errno-e4cd06527ebc

Best regards,
-- 
Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

