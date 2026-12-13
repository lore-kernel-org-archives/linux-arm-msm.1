Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148530;
	b=LsCMo8ByOeKZHBcfQeT8LvJKxjWegltaTjzmR8WmY8smNpXJqM/+pGzuWwEyVu5Op/c1
	 NgZ0g/bs0AvFHQGYa1SHLdCvUt4DN606unWoD/lK2QqCouhK2pLsLQe123eNF8kooBP/W
	 3yWSrl7QNzr3qRFEWRZuWWkS6zJWmfCitTNYOc9P9agLt27S4jrYugCW32p5ghDiwJ/+6
	 oHRAexVJNIIzdcTo58I5k0b5YN1OqqO7Er6TQpOsiVByD6pOypFyByYKwH/8Z+C5VjoTR
	 VpXKVFhuWGL3yZcVr+KTRviKEpzQEzIUwrKrJPbqbyk23X0TVW20x4O2lktDY/pFxcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148530;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6zdBRzK9v8rLXtl0Hlo1dPPOKXXOUqt/FHbCjcAVppY=;
	b=zM+KKkxwuV1K02ji1mUyj3Y/Eqa+0C7hG72kLg0jPU7+LphZAVwTpbzdRzEUxhKuaN+H
	 PYP64vGz8fNIjy4OhYVO5ky1bDbkxxpbxcCyVjkIUmStd1Mtw0vxksOq1zYRYN07jHCEU
	 uYK6vIZEPTgqJeH8QMiwM3XZR46gWLTqJNZKtXOdZXZyX2fTLQXKQl2zT95mujKiilWro
	 xpjq8eBfoqJLqOXFgP/wh3XsVayrqsx5WQczDQxCJLe1A6dVi/PpVY9kf6RP6jrm7ZYBq
	 IJ/OgBkTLf8uTfkowhcXzyeHKqX0bl9d6yyFiNgUnPQOtadyYBdxIQvpADbr57irz1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h0lt70gk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F5gSSBSx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376EF606A697
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 376EF606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h0lt70gk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F5gSSBSx
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaY6A2188448
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6zdBRzK9v8rLXtl0Hlo1dPPOKXXOUqt/FHbCjcAVppY=; b=h0lt70gkMZkn33g2
	srLMiD3Cdf4ubf6hiujVftjHBuUY2N+nBo+Nw5Z4MI2b8NyVbLsO41L5b3m3SXtI
	zvaM5sp8Cw2DV9LXzZW/NeRBXTlrgGBfgUgU3YTvLES2QdT1sr5hH3K5CH9e0JRA
	b1/SEmajctBwg9sX9A41Zovfz60/nkd9rytSyvpTRB7nw1HT65c6wCQ7HMv1Yvgf
	vGN+W4bjEGnrhSQXIhDM7ypRsXB2dc6LufOLVDtzAHhl95xxmO0SE45uQMQM9LPq
	RUs9qlT5kyNNLTbYUAAFAgtigdSYcg4Dy6XJ6nFaPegVS/zCbs7bLdtAzHkLSuBR
	ANeU8Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq28at-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:29 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so5444650eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148529; x=1797753329; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6zdBRzK9v8rLXtl0Hlo1dPPOKXXOUqt/FHbCjcAVppY=;
        b=F5gSSBSxzj7PmfOoJEZ7nl3rG0aW85WbWgKjA1heI8TZxcZejPdtfjyJT1gXc69Ozb
         jD9vQp2G6AbTZ2TJuRXuFJKv5t+CZ9JxOGe8LJjnHqSHE1tcofxM2sXFTWYDlVK7TECc
         ZtJmmJv/56cER7PIWeVJmA7sLkKmS73pKt/iDjDSRiIEyW129uL6EpZdJlacmgqshkDE
         aSACCqgIMEBYh3YuUBrkmXc/LY5j/XqI8T4+fe+gbsWSNctGdl0TGfdL8Np48xDQJAuT
         7m3mOT8AiLYNzeKrJ+WxpVIJ9sd8C+Aj6kAFkOUDAp5nadVQ8xhIPGAFitcoWqMuOSpQ
         oQKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148529; x=1797753329;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6zdBRzK9v8rLXtl0Hlo1dPPOKXXOUqt/FHbCjcAVppY=;
        b=2N2Hd0kr6tvr+0JdN4dnCa5+WnD63PgrVy9iTxKvk/Pf8RmJjG1jm7nh6o36zYFcBM
         8G5FxKgF7lbpprTwaLK3ZhFSsZ+9Tf3RSBbAnaLcPRJcjDTbvNAeuIV6oceDFI0qpgHu
         NU2lyLTO5ndlveFSoK0ueAwGBlMss/mcpWCtshOyliQnLWVOvd4/7keVayfQKKIkFs7P
         W3CSj6XcMp+V0FA5j5byoiLDd1FE0G4XR8r0O0iXq7QO8Tl2cP4++a0p3NUWYm3O82tz
         jGdtSsRBfn4xr/GsqwUg2KVP8XGVqyhV6UT+LkqxNN2bAXUVTi9zGHtR2nbM5G5NeuKJ
         iuCw==
X-Forwarded-Encrypted: i=1; AL+hErHajvfgcDWhutD8w6EkvjG/5dbFruS2VYmTs7Su38IvsQWCx+NEs6v0z6J5065vCDOF32rQj56JjF3s2jx/@vger.kernel.org
X-Gm-Message-State: AB4q+uGgPngi7d1Eh4xo64iyoYv/BEHDLceR8LA+b5MVohqdhIsJ6VCz
	79vcN2ZE/NGzGLkRuuVWNYFoX640gxEIBWqNr4BXYwaDDHsqFl4fQLk4ElIKlsc09dLOaF3yckF
	Nj9C2xDZHb1ljRuyC4dlJuhDJu0twK1/RwTfUCK9wwHwN0tIPwWr+0mvZJllJlNeBj3iD
X-Gm-Gg: AZFdTZdMF9itGHJ0QdBHBLIdxlk4/yVjmLfC/xPT30gSJRTjw9dKjbO1prWzWjNaoG6
	Dc5Lx885ZNxfNK3QRnQmjjYHxuOKYqs1+RM0A5b7rDwnWPDoB1IY4THpzS8LNaWaCjCIgS+ldvn
	uF+zZYNLmzL2sD5RPK5EcCUkXQOAVVe23FTTR4rS7FFdeCFIX5OGP1FSXLH3I3Jj/gbVfIq7St/
	tWPxegKkLz1NwM9rC/cRt9nrAHOmeO6MYmBgaW7zOA0V/h4dWaNo97KKBhsC6zuHAXADXHDqSCY
	5kwr1K8qsY0muwN+n9mlkELZm08mYih14xq9x7N/Hd2D+mcR9Ig7oGsjA1Ng+t9ZBNbNC6kRxBS
	BOEnOcj30XIyCq+xgF0Ebpb8ycYuuX9dFgzsjfDhZkmUwNiUky4O5xUckDESDVyc1tturWiZ7ME
	3gpK8=
X-Received: by 2002:a05:7300:7f9f:b0:383:729:cabe with SMTP id 5a478bee46e88-389fc94be1emr2780844eec.19.1797148528809;
        Sat, 12 Dec 2026 23:55:28 -0800 (PST)
X-Received: by 2002:a05:7300:7f9f:b0:383:729:cabe with SMTP id 5a478bee46e88-389fc94be1emr2780819eec.19.1797148528231;
        Sat, 12 Dec 2026 23:55:28 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm28588755eec.18.2026.12.12.23.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:27 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 13:25:09 +0530
Subject: [PATCH v4 2/4] soundwire: qcom: use the current PM macros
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
Message-Id: <20261213-qcom-swr-system-sleep-v4-2-1f94cd0d842d@oss.qualcomm.com>
References: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797148517; l=1933;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=0BCM79n5JbSHxw79pS+ohTXKz8q3XHYHxh+GnOQwAuY=;
 b=QCGetdWyOD9OqHuHazfXXv1N54mV/ltirW65FeTgfdz9f2jcEPkqSWc7+PgDM09qSIy+muI5w
 VE7ENJwJo4aA0V6OhRCIxCqg3udS3brv2XoSvKFywCkqnkdNU8v4w4N
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX00GtirWQgbJJ
 MLbcRzhnV4iRQEUykvwJPFrH3bVl9TmmSkctlK9urwH7VXTQ36knrUKfMSSFsIZxgVlZ65B8UXJ
 k//QimxXpmJir/pvJ68UKe6xPbMyqjH/oVIXKdYbaAifjZugX7y3AH4rX+cJmTbSfki7b1Z7b/V
 zgq0Lawem5i90HVFON33BwSeoqax5DydCXU1prkz+fGlKrAY4aJkQ6VR2XYKontfTTM/iU6RKVQ
 PJkB+9MeSB/qO2GBa3N1FOmPYt/6kIDK2QiLJ+64v/OfWbDiQHM7RMVFP57HxDol7CA9Xy13ITZ
 z9sNy8hNz507W7hGNGyTFQ25PPXWa73uO11TPlV2aRcdpl8ozi+fyDV3KEIg67TReIOWVI0jSyy
 MEmTPX+EvPv91qJDITqYp/nuqhZOHsDM/TD1iFg1Z58H9BPdhj1TibNakdZcmnbVoWK+LR1E0hz
 X5s/k6UZXbTrFzmbo6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX5zlGodQ7fjZU
 yGeZO6IHOrMXME2G2nzO+xQxkoKoPolNhERUMFyKfy2/SvQ+H34kCiBfllCPYBrPzgIX93NRQBy
 HS9ppTvNbjKx+9f0HqESqjzafdyDcTk=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1e4f71 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=sDqELAsgfg7AxNR2eyYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: gWlACJG8PKIuxWZznBd2CchNMGStLv9F
X-Proofpoint-GUID: gWlACJG8PKIuxWZznBd2CchNMGStLv9F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

Switch from SET_RUNTIME_PM_OPS() to RUNTIME_PM_OPS() and pm_ptr(). The
runtime PM callbacks are then always referenced, so they no longer need
__maybe_unused, and the compiler still drops them when CONFIG_PM is
disabled.

No functional change.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 9788a3727af5..7c505586aac4 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2082,7 +2082,7 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
-static int __maybe_unused swrm_runtime_resume(struct device *dev)
+static int swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -2160,7 +2160,7 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static int __maybe_unused swrm_runtime_suspend(struct device *dev)
+static int swrm_runtime_suspend(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -2209,7 +2209,7 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
-	SET_RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
+	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 
 static const struct of_device_id qcom_swrm_of_match[] = {
@@ -2231,7 +2231,7 @@ static struct platform_driver qcom_swrm_driver = {
 	.driver = {
 		.name	= "qcom-soundwire",
 		.of_match_table = qcom_swrm_of_match,
-		.pm = &swrm_dev_pm_ops,
+		.pm = pm_ptr(&swrm_dev_pm_ops),
 	}
 };
 module_platform_driver(qcom_swrm_driver);

-- 
2.43.0

