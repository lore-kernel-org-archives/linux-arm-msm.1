Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040607;
	b=cjvjHrhjbdMmN2F+gmpfR0ox7/9cQ+JRZxN07jYO+W6cdxlC1Dg0SvCLagjqD+u48GDt
	 nIZWUfwHquVqx59jkiBvEf1LQouTBdQCZsuiwn4GJl+lQBrOF9O815ae3AbcZaPBdrfJC
	 lypT10yUfBcUBl2/lhZItGr4IMOFsAw8hDR/hHifCjJMdMQ+lVFBn2ZeHVK+gr/Tl5cKj
	 eJVliwQjlOfhK7YTvw9pNYta9vchi/iv7Zxdr/7Ve8+21gbZpc9cKuAoMsDa/nH8z3+ZC
	 cdXWBuNXB8riRruaAZIGEUwt9JihrEbUL4ekOFALMHSn7AzOES24Akz4VdF2HEIcTCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040607;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5tvOqapNA=;
	b=tSYTYzAkPC8aeTy/RAHf2p7fqi9u1FG3BezXncVzW+xkb0wq/rlHneCNNdgmrhwzgfBe
	 cUlsNMIMXaJx9olH2mav3goed1rkxIDdCtol6Uyu3Fu1UX6Hahr9ck8hepTpAaZofLMkX
	 z/LsXSkURopFhh45hT7TJl5KCpbjg0iSlJi8gg7sb8BJWK6Ov0nAaX42jhMBpOyjyI/zy
	 FK6y27CTBZIs/ay4XDfBNaxY0h2eJLG4LizhvJPvQX16TUNyr4oBGne3mRNKaSp6UpNXc
	 UritYNAh2dGs9iXwrZpCHUZM5NabD3r6jdnw2CDZgddMonS6IdyzYPXY/R6H4VaXeLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aoJkQ8Qo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNvByx7J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D7D606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D7D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aoJkQ8Qo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNvByx7J
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3bEx1431331
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:10:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5
	tvOqapNA=; b=aoJkQ8QoP9szV9z4G3OR175zNkfYyVRPXG8burNuAiAhw2UR7dg
	drjv7MrCqRB0gbnFLMAU66kEfIxTfEkAZwnPjBf7N6tT8jRTOHIDP/+k6Yd352Kb
	pEKjKGwYY2KSnXYCXHoLr/aH5TcrMu3wKmeU+09YzTtIfRo4P6t2Vl0dv3wedfa3
	8HlGvTdn4/ZYwFBUOOq/7/MKTupT/NXa0hoGdqcG1JhD0iPNQbC1SvGWMbpilvaY
	CZBd/i7ijtqOnHgPeTEwxTf1oevsVFh4qdRRXQNThDjxUa/49I5d7cIS6NMnW+CQ
	5/Nfv9iKuyL/sdussLFAPB5XfwKAFKILG/Q==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drfgb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:10:06 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862adf80a1eso10525370a34.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040605; x=1796645405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5tvOqapNA=;
        b=aNvByx7JIAdS5BPVpzntiljmy7NIptyn2wm4FmcuobueejR5xjEn1YKvMlj2Hni6me
         KOd6EvQD8roRAFHzCPUOWXF+3GiHi/tas1QC4YPJb9Q0Wk+j8l7rk7TGUHZpzV2EAaQi
         MSVKyL8sYUrtxENWhvsVlhiJ/f0Y+p1HPgGqnInVtzDM+KIxnSsGh8cxKhe1dwzRinpO
         l+8wvevr7r+gYrd/Wd08ikncb/3me9h9hKXv0FHJ0Z+pGmKwi+odPnSaZs0ACAiZOaGg
         M6t4FozpctTH/EmwusYGbXPYdVBgPort53pCxPxnf03/Gp8tH6efAPxYZuI2WEgjg/4B
         fNtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040605; x=1796645405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5tvOqapNA=;
        b=EjaFGFLh8yieyZ/Aln/X2CFWc+gQQvtXNv0KQLe6Oh7vo8E2N+CHtKESWWa6nCZd89
         DNSfqPdRb7lnle42u/82CuDZF+R4h6FAFqF5i4m3y5hkR2X9S8pq4Yi6P9aDu9u14p91
         bpCoJVA+9MUXoiuePCcjR/oZyb0zELZ/fEksdcnZ/ulKrsjjpddnNi17Rm/pF8WLAImN
         fmkD0wt8UncdB7qoQ9FIj0mnhYR37PoDn62s31diBvGCrJAP8gupSoVlJM9LioZOZIn3
         0hZXYYpSPB2LuXI1VORridIGjFckoBA3+kY7QEYUQzsTTn3TDgAHYabTzZVTCHH31uCk
         rs6g==
X-Forwarded-Encrypted: i=1; AL+hErGVokx2Fks2odqSBL4ibyCD4mzFQhNKpztKG4IxmUrKyNJnHI+NQf4m8+JrieHxVmqkXplap8MKNarwflPw@vger.kernel.org
X-Gm-Message-State: APuU4Z/J6Tzc0ivR4RjRtEKbTtnv9YWwWFMw5uqzqwF2Wf7IGyFwY9p9
	pfDIiUQb7u7xpeMyRKEUtR7nJz2j+x9+Zx0z3RvhbtkzkTSQTl9YtP8RDtDimH6AmyuqhNx5vqD
	OdClKjc61XUlHv3RJ3+9cl0nEwEb9lPjupO5TkLN2KIZ44KP6N1McN79j+k+mCJSWm5Dv
X-Gm-Gg: AZFdTZf9rOCRwxmPUi/p96rR7WBIH5d1PnzqXwS//lb3bvWzGdjsxqh9L3cwubziIIt
	nR3bqCDgr+HBBLrHr0FmrFYqCZZO9TdcMKdm/CPsirBBozZ2dC9PYhyYzofAa84x9/F7cv44/uu
	BgCjreMYkzPAKubSY1ATJwYrbQP8pUxEYQEvQNZ5zV55fA/XI+fjzM6QWHJ4ezwHPCvM9bNLMmY
	6D7/N1I9quXtg1rcUDm9gNa1eYgd388+1udpwPX+2gae3RNX0ocvxnKN4rLXv6+/X8sAB76VPlY
	rqyUPyNC4En70+TxnDTWAacIhBDAfSoXDY/LRbUdsMr+TUA3/cNweyG7KmHv5wJlKgL4hhVf14o
	xqJnslVAzC1lELB/2uj0RRV0hW/Nq35EF/1xVySIaVjVg25iJ4ngqb9uqxByRHxFxx4YhH6iSLm
	VjXKUq88ap/1W/TKDbJsES7u0Y76fNFVsjV6UBcA==
X-Received: by 2002:a05:6808:1910:b0:573:4714:5d7c with SMTP id 5614622812f47-57a0ad2a864mr35302811b6e.66.1796040605545;
        Mon, 30 Nov 2026 04:10:05 -0800 (PST)
X-Received: by 2002:a05:6808:1910:b0:573:4714:5d7c with SMTP id 5614622812f47-57a0ad2a864mr35302787b6e.66.1796040605092;
        Mon, 30 Nov 2026 04:10:05 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a31929223sm24799602b6e.1.2026.11.30.04.10.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:10:04 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: rishabhb@codeaurora.org, sidgup@codeaurora.org, elder@kernel.org,
        sibi.sankar@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] remoteproc: qcom: ssr: Check kstrdup_const() result in qcom_ssr_get_subsys()
Date: Mon, 30 Nov 2026 04:10:01 -0800
Message-Id: <20261130121001.799528-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-ORIG-GUID: S0uu0LVthQdynMzaFQfXBg0TL3szxOgJ
X-Proofpoint-GUID: S0uu0LVthQdynMzaFQfXBg0TL3szxOgJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX6FShfViKaqNO
 hJF4wtPDjlW3+daBIitrgt0Lkpqv9+6N+gWgeh8JJTk/gogwNOINyQ4xbXdUHQhFRiOPW6+Qe2O
 lGog4wA5dj7hxRiEMcDaMMQyWKLzaD3JPBRZbHtjo1OQIJeuvqtp3VIp9HpZ03A7wxr/e4cxeUZ
 JUN+CvhjZcZgFkWsjN6btepkB/vb1nt1Ql4IEj9niNoJdMXBexgaACrQX3VxrcjhnPAf/hwAzwg
 AdtEoJ3CE0kOzLYQKkMvQx0fTa/8IO7MJzGpkWDsx85cBd7vPy5WPZqWLbUVplrmBK7rbInmZVs
 705TTzQuwQOJ9AKxKR/tcue/pzElq6piqs5bUGpLhf48X60p/bBXH9MU1vX+GvhihQILZwx534p
 dAN881FVnu6jj5Gz3W+XfBsV8Iru7g+Wm8Rk2OyQjQKS9XingoGiS6UmHA/B+mKQvEjR3Nf76gi
 LBPHa6OVp9XGqB9TKJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX0PmRh2jpCOOp
 GGqZe8iBt89wC7MSRaVcT2cYk9dwKDyaWVvoNXJFQ6jAaN87odPurnpep6JvSRpr5MhlZh5quYY
 CodvvYOHpGVSg+SRAAHEZsBNSdHHbcs=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d679e cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=pnWX2HopPRZ6bC8kK5EA:9 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

qcom_ssr_get_subsys() stores the result of kstrdup_const() in info->name
without checking it. On allocation failure the new subsystem is still
added to the global list with a NULL name, and the next lookup does
strcmp(info->name, name) on it and crashes.

Free the entry and return -ENOMEM when the name can't be duplicated.

Fixes: 5abfe5cf0b83 ("remoteproc: qcom: Add per subsystem SSR notification")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_common.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..2bea0c3a61a7 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -395,6 +395,11 @@ static struct qcom_ssr_subsystem *qcom_ssr_get_subsys(const char *name)
 		goto out;
 	}
 	info->name = kstrdup_const(name, GFP_KERNEL);
+	if (!info->name) {
+		kfree(info);
+		info = ERR_PTR(-ENOMEM);
+		goto out;
+	}
 	srcu_init_notifier_head(&info->notifier_list);
 
 	/* Add to global notification list */
-- 
2.34.1

