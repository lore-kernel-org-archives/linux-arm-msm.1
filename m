Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922489;
	b=Mo1jrZs8fosb34SJFrF+ObdF7Uz7hTPRRN6uNklK/RfT8da3mVSwDUoneSfbuuv7s9dt
	 r+bgS6F/oTNoW7LOMVD48hCR7j1wrkaI38jtOqRThMEjaRsD5XOa8e/V9gumo0wsHqzHS
	 Ay4QcfZbNkGljxZwarTwe44yNVd6s1Wq4bfoiuOk1qqB0IWvR6Ko9LuVjRAl9TmYQS2J+
	 ObL0YK9rC+ML7EUrPuhFzEI/H2832Pblh+nZL5yKASau04Hk08I35hqgceeuCWd6M/Bnc
	 he19Ef3zMBGuEcQLTwkCNQB6DjES84T/A8A69o5FxO0FZhV34xxkQ6tok3dYd1OzN+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922489;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KYmmvp7dnEdGBbDAxce9xpQthLV2qMaHai2DL0BO0j0=;
	b=oigBWYOBPpbqYlwWIlRXu6ibEZ8cc3jctud+19B1NmYsPYzoUZ+ZisRlXWnHuwEVtXyk
	 ieZ0EWRnrcqss19EZwHh6k+d+OxiKcqIQSaF/Qr7l/7SOiBX5WXVshIhbEpCWsoarpqYt
	 p/K7i3ZzQGlx23Iz9BLcPIJrmmiKuleTZMkRy9hl/GatkOMW2cYSDHguS6CJqmh2wZBOy
	 7RMwwNRNBn35rqTQxjxlpmu2LK1dsQ6DAhp/62B/YYRsjUGo0aIgxJJrK3vSC3u/Xupi+
	 HxwHbUhod5asgzwGnqQaSaFMfXXlPa4NbxsHUCSaPq5jJlstf58Kn4+HS9ObHejC7wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oVK+dbyM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jPC5h350;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA66A606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA66A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oVK+dbyM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jPC5h350
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VBcA572240
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:54:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KYmmvp7dnEdGBbDAxce9xpQthLV2qMaHai2DL0BO0j0=; b=oVK+dbyMQ1BczQms
	0OJguF/3HPztP/W46mAJJpGoB4kKmNSN/aGo9Z1pYf2F0ggmsthSeaT5E9ZxxdzF
	ztEhWwKNGCi5NpUW/B/5r5nTqP2408XdwUbZRRuPmG9q8GpdeOarpApTrgXmTmhL
	nH+TkXDiA0oCv58NZTYyCTyC59yKPx1jNxx6R3u7kyaby2fbFOku1II+klTFEg3l
	juOngRW+2QbF/H2NclIJm0zEmXgSbMfKFOJ6L8UC/ZLNFxXlM1PN7u2iVPacU63+
	Jfpjmm+T1XpujCdjmrfFwo7hBeZl/BY5C8DKCj5hYfLXerY2PiQOuo0V40OP37zB
	JBAh2A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0ua23r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:54:47 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba327a527so723965a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 22:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922487; x=1798527287; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYmmvp7dnEdGBbDAxce9xpQthLV2qMaHai2DL0BO0j0=;
        b=jPC5h3505eIbP53coXtsXxsybVkcw2ihTz+j4uQWoEfPTjpAuHw69yH73F2Wec8302
         Epbq8mRPvO6la/7XYttiHqwUxy3WW2vkBA6vYCqWfwgkAhIXir6Nq4sC4zED+aLVBC2k
         zq+M5QXuM7vQK1Rfkin9WrI71W7ziyyK958qa1cx4GLE4cl1AhwmCXTz+6k7M+o58GvA
         1wTYTW9w+iO/5gjjQsDHkt2bSf5v8cU/pi9sidqSZ6YTVm4fP6ngG7Il525kJGLLcdhN
         QbdXYhAfg08MJjwu6SR5GJ0p/S0lGYQHbSDXmapyMBp4ihpZcaiNQAHN8lOhhgE/Tciw
         1zew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922487; x=1798527287;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYmmvp7dnEdGBbDAxce9xpQthLV2qMaHai2DL0BO0j0=;
        b=eyFt+A5rkhPzq++KY0h3ooV5tWpDCaddf4CPR1cV1x8NTeaQW+dSNCNOdiacZ64O6s
         Jm8JPqDT73qk814bK7ofKHrheZ/bKnSEb6IyczwCdYlG7qgbf58Lr4IuWX/TxM2/dIOO
         XsIpudsWxSx64cgqzvUl1mz6Q48trvuShDjm7Xc/ybvmOWiRsAaJmSoLwwsN/7l5vHAa
         ETIW8Dr49Npa3/7H4kfd63yEcyUwugKm2+ESyjFiWEONrbayRESebe64qFrqF1hQ7XIc
         xx/nYECQSw3E9kNXFWKFc4zk3YHL/cSWLjEut87mLBwQUsezaT0k2tY+yrAFtqjxJT8s
         vbOg==
X-Forwarded-Encrypted: i=1; AL+hErH8Myk/DS1y3oYr23o9HlvZEipAxH0bzzfByLplXK0hFfo4saiaoyTHa8LOTby3fuJC+2jlCCn+SMAO9sWU@vger.kernel.org
X-Gm-Message-State: AB4q+uHLzQogCHpIGi5BsSDxIvYoSMCsDOlpfpaSsY5pJW1ScLycB9hV
	Ut2dcqfgw6Fqw4Z5xnDz95/laFWw5yNuy5SdCcVDipUunUBK7aYqWzEg86FxGVCyiccyeIoGnig
	HIYurkqF1btIVSfOQ6FbbYCs504/eMpmCrtxvM/WyBYOsIBHD1SM9T8fOngTIuIc6xoQ1
X-Gm-Gg: AZFdTZfFScrlhjYfC90WCvqJ+y9RnDWCOycHzuz9LPD3Gvb327JNO4Xntw4Cgy403ST
	BTNXD4HxiHnwyOmOS5DKq8N+hpNPftQZ55JqOI40Xqd4nZ6RD5EKnvRoQmnxWVCdj0HVTdPK8yu
	TaTHVkJ9Y+gl6LVOj2mHh/ExIbYneYuIutV+gmWK7a9ztXu+HtVFHt9Rb/HnDStfW8lLUcCZcVB
	UPk6Df8/agKmKkMoAHp5y5WIHVuStqHWTuuG0ObHEnu+TmyShnsZwRKe4QfGPP+etUkTL5+AleZ
	LOiXhCP5dJzy7Gh92wL48fHDMu00NiWvJqqQuKTs3U5uuqy0yhYhYGpzslM46EeW63gZXjCeoYl
	PmUD8rmg4kLD+XuAFleJac9KuxoSH/GqJBrVZKRRsmBk2QdTGrfGRVK3ajw6fX+J9LdJgPSqyeg
	b0xCBpIscfn1bX0Bk=
X-Received: by 2002:a17:90b:2801:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3bbbb7c373cmr1063317a91.35.1797922486596;
        Mon, 21 Dec 2026 22:54:46 -0800 (PST)
X-Received: by 2002:a17:90b:2801:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3bbbb7c373cmr1063309a91.35.1797922486168;
        Mon, 21 Dec 2026 22:54:46 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:45 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:20 +0530
Subject: [PATCH v2 2/5] media: iris: Fix leak of the formats in the
 iris_open error handling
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
Message-Id: <20261222-iris-core-open-error-fixes-v2-2-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=2050;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=p/pzLC0Sjt4yzyU9y9AyUnf1BBkP9+TPMCqkYZHiSMM=;
 b=gzEiNYtFgnK37HlPxOxOyDJ92aibY6BHXwtCpP2oEgpRMK3pwKbJRjsxJfwow1gPYa7nA/AA0
 KAjGbIsmtPhB4zrw7kVC48wYQecquOXR2tnEOy5Snartu0WZJ5ehK/k
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-ORIG-GUID: BCqx6Fp-sqDKRweb0XEoK7PkXaZhYKXR
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a1eb7 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tFan6HMktA0eQjW-PiMA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX6BEwrSKFdfdb
 CRZwpBVyetSB0timexQtglpktaVNdGKPgq9GIaq63xBofmyUDsrOmzK/AbXZQrF9bugxwAiHG2e
 qmrTMI0o8TL6qdCj4psS64BPtYpXkzY=
X-Proofpoint-GUID: BCqx6Fp-sqDKRweb0XEoK7PkXaZhYKXR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX0QL763HZ3DDz
 K3F3PZ3KKAml+RmDR3MARSsYALjfWaMJL0jnOL5L/wAFwzoieYEl6w/3M5y7v83rQlfwcr4ebDg
 wIF6fEK6YCCWuCNG+XirxDLP4328HxnL3bDWkUWosKjPCl5TNnX/NLKNwvKV9VoFaYQRMgf7sj8
 cgQpucZokBavQVJGpAoTYkXzgWb7FOq6mZL7Ni0GX+L17hr2OoyMuaRHP7hIGCtKKh4bx4tvwl9
 tfbkRyuxBXzV1d1ipaEnT2zjvzQKgv98rV5ffCzaN/pDn9FsRR8CLipTgAKs0bTV41t4IKDGEd+
 tTyO4LsN4A/wqC3D9QFa9D8ZD+z9SUnPv9ZJ0a3gHq/e3oyyIgIgATyPRxfdWio0SaFUvy+8lH+
 jhYgm9BWfWk+MSUMQg2fXf3wI4B1KKlBp/RTCSFB1Egbe54wWcpZHKquydXkoM7j1VxYRJTYhUB
 inhoIUXYPTcLtyX3KJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

If the instance init fails after the formats were allocated, open does
not free them.

Free the formats on the error path. As open now frees them, drop the
free from the encoder instance init so they are freed only once.

Cc: stable@vger.kernel.org
Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_venc.c | 5 +----
 drivers/media/platform/qcom/iris/iris_vidc.c | 6 ++++--
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
index 2f2c56bf9122c..0be34d63ea022 100644
--- a/drivers/media/platform/qcom/iris/iris_venc.c
+++ b/drivers/media/platform/qcom/iris/iris_venc.c
@@ -22,11 +22,8 @@ int iris_venc_inst_init(struct iris_inst *inst)
 
 	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
 	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
-	if (!inst->fmt_src || !inst->fmt_dst) {
-		kfree(inst->fmt_src);
-		kfree(inst->fmt_dst);
+	if (!inst->fmt_src || !inst->fmt_dst)
 		return -ENOMEM;
-	}
 
 	f = inst->fmt_dst;
 	f->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 0101983c45055..c4a311bb522fa 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -220,7 +220,7 @@ int iris_open(struct file *filp)
 	else if (inst->domain == ENCODER)
 		ret = iris_venc_inst_init(inst);
 	if (ret)
-		goto fail_m2m_ctx_release;
+		goto fail_free_fmt;
 
 	iris_add_session(inst);
 
@@ -228,7 +228,9 @@ int iris_open(struct file *filp)
 
 	return 0;
 
-fail_m2m_ctx_release:
+fail_free_fmt:
+	kfree(inst->fmt_src);
+	kfree(inst->fmt_dst);
 	v4l2_m2m_ctx_release(inst->m2m_ctx);
 fail_m2m_release:
 	v4l2_m2m_release(inst->m2m_dev);

-- 
2.34.1

