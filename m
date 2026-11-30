Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022843;
	b=MiBtM7H6BUR7tuYvruIrfEY6iUj3wohDuJ9IbPc82zHtlKD6j9IVWoAOteMRvR4E8w2M
	 bwdDpS0Sbe1M++/Mjqnum2fx103n7MwpEhhzJ63SV+lGFXlGWfbuV5Ou0QU5V7UM6jPMO
	 WAqxSVdiKmcY0DHX414WBfNrUiMDOLXHg1yMJsWUFbkHDl3psstFhtd1jCOViNBH55ATx
	 fYiaIhvreG/iYgJAw1WUtuwiI8/wlKd75Cn/u1V5ndyvh006SOWR5NuAbQO0JvDLPkm6v
	 6wDfbBnRccV1Xfc/DabiWVvEULkeQ24UQjFXaEvMN72SfY9bqt+mKWEtpoZ7w30xlTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8YEXclx5BHKL1ysuGAyOT0sJpE86+TbBtdzm7jLkoPM=;
	b=qSIFRLlHMPxXCQOFREP1KcWnL/BJcPeKdRIvllpERLRwa2ymPHdwWF1pIE0civnjDcX2
	 ri6ntvDZTzbPpTcqcHkTCgfu6bcrFMQQACbuHqIxUyXoJzWwOoPDEWXhLW+0UZOSCbjho
	 sS4tTmibHgdVTKk6PilENaOP87kNqchXtMkZ2vMpTsDHn5UYZD49ix0JeT7UygPA169gp
	 9dR8gVhNyNtzU+bvzZp+jwpFkv+46HI6sbk4JjmEUxah35cR43gv1kdSR/Xm/QJ8e/5fl
	 GWbEjHPQ0XCn9JszTvwzGITn3M4+sDKqQUnws5XmF7mJ801qDW7nsosro2pSB3pSN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aeF2wlzi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GIJ576Hr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5259606A32A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5259606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aeF2wlzi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GIJ576Hr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GHkx3991667
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:14:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8YEXclx5BHKL1ysuGAyOT0sJpE86+TbBtdzm7jLkoPM=; b=aeF2wlzip+p0w8NX
	YV1p1FPmBzs0hmY2XC9Ak4a+rQtxk+1e9lTbA7ZKTjSkFGY8XW/ef9QwPPVrXzsU
	WTlw4biYR10HgF4JRPo5FXJO3/aR5DgDPDCU2l9NLv6P/SZ70T9nVCMf4jiRZqJR
	Je6rN9f1JJ2MCZEtokpLgNpD5p9VWf2hCHqCut+qPHgg6IuOQYHWGnJYCmDwNNnH
	t1iaAI7WVMbhHeDhOkJzmD3c3s0EqwD0j7w7E1MEBtIkfManiLm70KGMQ+b1pRAa
	P1WBIq4W90sgDKr0DkGdyN6ooK8YTPcVvO7kCBNEMyC/YTJIkbidosmbY1NA8QHR
	+FItJQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1ru6p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:14:01 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a065e2933fso2087682b3a.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022841; x=1796627641; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YEXclx5BHKL1ysuGAyOT0sJpE86+TbBtdzm7jLkoPM=;
        b=GIJ576HruozRI8C/bi0L0ns4tSOCoYxgkQrdC6GSSdLOypbmRarPCM0WjO1y/NFD+R
         4v2+PZlOJFeHx9umKMoryQoAV0q5geFA5K0d5wzFpGHKI4aQy8nDPNYLXfpK2Tjy1ABZ
         TsuxcTTgYtoeN7qkbKyrHa6kWRE6z3NH4e658yuiJxKfOv5LzC0iWl+xYQbIjwpbBcPm
         RYEjraobwdiMHztGMmhpdGxj2Rgm8cdDwk+0IM3N1LzV0OSs/fj+/OUzkgndHAVaUMqm
         lHnbNjtKTB4PP0VflAnzb4DJimJ7/cNJFmlGgMicLaaXZNhpdUFkhjqsB0J6cg5D4eXx
         2ifg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022841; x=1796627641;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8YEXclx5BHKL1ysuGAyOT0sJpE86+TbBtdzm7jLkoPM=;
        b=kFKcChRMbO7CuVPwBMGkEzjmSr/tEHAoCoUVwDGGC9P1aSfrxHSSU/xN1wHNOrBVfH
         pRxqu7BMm9tZ584SZJ06kMBjvw/U+RtMC/aZgL4EMXJh1I0LjUigtWlvNLP+iW5NanlT
         rsUWy/z1CUoKVMEngN1yzmger70keSqc4GnK/W0wrNKuOP+tI1Ge9lET0v4mzb3ShA52
         lZORRbV6UZlXqhYXf9W26JHKAT3Kd0O147aVKXS45FxiQUFeR3PG5os4U5c7vRJ0nTyx
         YlGc63tPig46oKe5rODzMqEGPI1QNqx4cJDPzHJefVoirndOe5mahoaZ5In3nIe/c9k4
         5RdQ==
X-Forwarded-Encrypted: i=1; AL+hErGNUQ0oihrCVYoIdj+IoouD/4SVc+0IFVp5sct31Rw4t7OeXQNMmam78wEHtVH2/ZYXL8kJ6+z28/+Sn3Sl@vger.kernel.org
X-Gm-Message-State: APuU4Z/IhPngDTlks+BN1ltXRX1R1+TTwnlU4YfcLBvkV5SyG8iBeKGa
	GsmhVDWN5S4TMKkWKgwUZggehh45ZgntVX64RrlI1S8ziziWKPBHla/qXu/dp9KWl99QB3mLE4u
	A4GOJ7gamKTdDS9LhgSRKqASITbf/BR8rmAwmuQ813bpLkQHiBvObq05VJyndcfLVKAEwjrC8h8
	oz
X-Gm-Gg: AZFdTZei/OYJVSUVrzPu64ubm+iw/73a/weccUWawpRJQphwP6c2qu9nEXOXkNhVTNG
	yb0f6oxqnk9PUNMXXFxqMVnA2Tc9qJBLCaDI5W2sI5qjt9t+6tjuI3RzlBHw+g6BZxUi0D3wQOB
	DZoQJHyZ0IK/a1ORBBA1IE/czcyuZWnBgPnof3wHaALKK72ihbJWf312lL6/8D17g0N2aD07LSi
	CKwROb4+g9sxZ/Wv3tbTOF2l29beKbVQziAxG1nMjystBhq09L+8RveuJAE2LGbVSmATvOchiTY
	LqMuWRtbUctLaELjiltbN8kYB+JXnxzYoQ9P+buJkJswP9B7UyaUYd9BMNv4w/FF79OTy/GfCkk
	wqS8M3j6l1oRwyW+7zxXWhXIIC0FyjtDH8s7CbVIZFpHAjh2SMOdR1brl/QmFS8NtJDvlti68ER
	0mwg==
X-Received: by 2002:a05:6a00:2389:b0:8b3:bf6b:6d2d with SMTP id d2e1a72fcca58-8c87c38b46dmr31276982b3a.34.1796022840620;
        Sun, 29 Nov 2026 23:14:00 -0800 (PST)
X-Received: by 2002:a05:6a00:2389:b0:8b3:bf6b:6d2d with SMTP id d2e1a72fcca58-8c87c38b46dmr31276962b3a.34.1796022840212;
        Sun, 29 Nov 2026 23:14:00 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm17660310b3a.4.2026.11.29.23.13.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:13:59 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:40:44 +0530
Subject: [PATCH v2 1/2] soundwire: qcom: use the current PM macros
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
Message-Id: <20261130-qcom-swr-system-sleep-v2-1-4f65a868813d@oss.qualcomm.com>
References: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
In-Reply-To: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022834; l=1872;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=N2uMPupVF645zFX8IeIgk97YPD5jU8lrHkBAuXKOYRI=;
 b=695yHTWW4TO/H0o9MHibr8iWqakHHf9IgMkk10oLG+HdlSxxogzHVkd/55T2tHAcMrr0vlxz1
 QU6XMQt1RW5B4ImDakEKKjaT5C1R4Y/tS9oaQ0wJqUDl2vpU3bRwczQ
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d2239 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=sDqELAsgfg7AxNR2eyYA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: M1l-v-TdnNvQr9w-5_gO_v5juuxUyGIA
X-Proofpoint-GUID: M1l-v-TdnNvQr9w-5_gO_v5juuxUyGIA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXwWW+z8k/BCMM
 PiVdrxa73V5gFaYdzrSe9GbUpqWMUIBCNCf7mhVwGoVa/RHvET1O4UF3F1FWSeZNcEngHR7qnq8
 VYUKkD14gIj2LVSO6npA+IjGMxuLNEoXijITdXqvSJEzxpNa9BR+xEQou5kswPY++0OFUXLOGo9
 oYf3RK1rb2EFf+ioM9unFDit94Bly9YyXjb1R2g7xXyvbDiZw09VbSXiBLS2c0FtKVg4aTGzQlo
 DhL62Yiuky/KUan1eS3CH1EFqy5fDfNEkif0AODUdWudfQxCvSxqZbgjfIisB6V3wolOZjxgp8n
 h6b4sc0x3wpPF8HXB0LGdrFFgm4ocMxtYP4lhlpqGmlU0WMJnffnimFs38RS8Ztb8xHd3G0qM3n
 uDnlfmdruvUAIFW2RmH8Hf9Kq28muhn9P0+8li6a9jMUwGqrTfQDyt01/E1/3utnL5bCfacRDqH
 BnwJaK7bpcY5H4vEktQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX+sqM+dBho5mJ
 Lvr5rCvBYDidj7KcVBOVubmjmEpaxmxo1yv5lp5MaS8cTpHsOm+r1KsxeD51vKERhCm7XV1t84c
 r/Cb0Siyo45sPWUJQAW0qTwJKywV2Ck=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

Switch from SET_RUNTIME_PM_OPS() to RUNTIME_PM_OPS() and pm_ptr(). The
runtime PM callbacks are then always referenced, so they no longer need
__maybe_unused, and the compiler still drops them when CONFIG_PM is
disabled.

No functional change.

Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index a4cb62897192..4cd9093c303d 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1790,7 +1790,7 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
-static int __maybe_unused swrm_runtime_resume(struct device *dev)
+static int swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -1859,7 +1859,7 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static int __maybe_unused swrm_runtime_suspend(struct device *dev)
+static int swrm_runtime_suspend(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -1902,7 +1902,7 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
-	SET_RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
+	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 
 static const struct of_device_id qcom_swrm_of_match[] = {
@@ -1924,7 +1924,7 @@ static struct platform_driver qcom_swrm_driver = {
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

