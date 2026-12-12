Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087321;
	b=erwpOFSNqrcVC42jnFAF+Z7iZM2gM5baYuCr2zcuQthi/lo+30zfFzxWcdzFKBbVgbh3
	 YVkiDnTnQlVwruL0LFRjtWsgjwZ9ilM2hNXJD9yP1bGKcXU4WT5hCU06jKeLccotNKg0U
	 Wh1IJz/aGfiIPu7vLLtF71y0J02OvhaZVMiOcTlL+oitC0+WNTYMkC9G0t7G00Jqal8tK
	 pk4q7T8/5VBGXS63xd+utlEemMdJ0y2Wd2rUyCEZdnyagG0Vd4ogNSt9yh8scCichSvmx
	 E7nR7LE0C4ZCVc34F5jUb7VCZ7COJLlKTrjGe9+JqnWP9u3fRZHTELRyJ92JTSm4OXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7gtfK4e/jy1OrB6LGXcRz5nEF1LHRGfSvLHoRgIQ5NI=;
	b=3CV0fC3k03SQbH5kqDaJnsdr65s6A5ix+OelQ9XWmWx187QYARuEO4+awDCxbyOYCA2a
	 figVu+90ks0RCLqNzKMJ1KVQkoFftXDud3BXvdrUA1xr/qBhAV3gPUB6yaf1yjFHBwX/L
	 ZgTKMLCY1Zv5ZVNMk862fPnxTPg1urHmfTRS5M9Db/JSFVANG5GmX4wkZ4iSa9/kSuZm+
	 /ugge6KgwsmSIQnB3s/Mwd8qgggIl7fDyE6WcH4lhAh2JF8F+lqoeDWNYGr0X2jzm3Fd6
	 9zmnFlEcecc32o41eP7JAnlqgMrsr7iizQkXaKfmXhfySnjYsp1Y3WxFKSJYVALRhfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+ij5O62;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgT9t56n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54B5606A327
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54B5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+ij5O62;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgT9t56n
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58YYu1661842
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:55:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7gtfK4e/jy1OrB6LGXcRz5nEF1LHRGfSvLHoRgIQ5NI=; b=V+ij5O62ywQIPks6
	g+uj395t9JvnQ87zIlho3XrsO/Hiqs/8VBiKg7AmfD8HWsN3h40vSo0p5a8Ztxxx
	Q0DwLNqT3kuejyY9ioz9AejDeYUHc79rBD50A2eczyxLGK6nmim6YPFgXGO6flhK
	SMd1TEt6HSLr7wa4tHJtrmnRM9aFAAoWyAwQSq++C/3xDqzNqO0/9fPwwavP7fpT
	X8cJ3ZJkIaHzuagcPst7zfmnXQrsLe8aFNWKYaQShMCGMswJDIL1E+wYQelwQcoK
	3l/c4Ky+id5MsZsdV4BZU+i1cru1hfKSLMdL23u64xUT48X8oNXnbUO/dXP/2keC
	nkRwXA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt8wvm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:55:19 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so2443981a91.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 06:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797087319; x=1797692119; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7gtfK4e/jy1OrB6LGXcRz5nEF1LHRGfSvLHoRgIQ5NI=;
        b=bgT9t56no8n5ojECxjc0RSACITLt24WnegMbUXcNEr9Rp+iZjQk4p1wDKf3WOZI5gn
         6POpQvjbbpubtQQiJg8saLdVXBixLAtw480T5yvYgvu4WDg6MVS55VO13FExaUUrs/Lk
         /Zr0nwMwxTp1KjIDzQ7wVUpYRcJBIr4o2gogTFpaic55j8YPeindGLGLNmJQCDj05CPV
         3K7DSUL4W867R3LKYd8GfXwzxmkjCs5V9r8r4/OI36FU96VzhUiV6UK4NoFR0e/MhEXD
         gU5knZBfDaE1u99iWiCxZZ2CykATc4hdiqHhK+cmDP2ZPpQYiB7s0cU55V6R29b1nz69
         nTfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087319; x=1797692119;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7gtfK4e/jy1OrB6LGXcRz5nEF1LHRGfSvLHoRgIQ5NI=;
        b=SX8f1CFdlPMQSQsdXfBxWBT73B0PgHXjcwxB/DJgvYJelKfSjpm7BsrGcVOf0eAhm7
         v+I2JBkmhu1uDgTiNrXYUw8wT6DoO5lDhZUTOdVHlH6nV0M5RIG6CptOxjJi+lSrYB9q
         q30lDDcLR45vYLY2PEzq7RiIIQ39zMch+sZFjQ4OgvDFbhoa2ZkxLf5bL84LOEj1fJr7
         V95CWeE3PCZZsYpIO98fRcfrzngKaVTlfhLqHVd9xwnMMmTQobay8ZkrEjLVRkY8/01w
         qOJFclVk9xvDbAwBqJTCMV59XREdQZQMpF3ModG5MS20Va6k/Q/MA5VOSUteimsQwbLs
         DcyQ==
X-Forwarded-Encrypted: i=1; AL+hErHdiMWIMAMFOGzfadfPxBI9/uv8XOuV/guLash8GIdL/6hmKOjqhYqYhTj7AaPv2BgMKzTOdX9zPG0SAlY6@vger.kernel.org
X-Gm-Message-State: AB4q+uEnR4akmYtl7yCHYaVqhpQBmoYXdA49HRaaPj9+Qn48XKh6ijVl
	QPcg5J85W8JSJS6J9NTYA2bGnlQCCBKfnMMwYvsP9/F0ir60i3R8rv5Cyg9+5LbSmBBa0W8Ryxb
	juhpAD25EzPzIFkoyQ7kLw+SzrLYuxH31loppi9q2MQM6O6BGJ1oOwEhc+KkUSRzNJ0gD
X-Gm-Gg: AZFdTZeyvFv7q4v3spXVBs7nJigPu+/H+m7HGIMoInZywKj6207CZMxNhPVYmIbotu+
	7R6rEVgXxdP6SOY2cfymz1KVpqJH8LNxgxbjP/qz27iopWbzB2zX6lQqr3Oy/qJX7KPa5fGtNTx
	4i1d9T1wpjEHFCnvAIB+OOs2AyE8q7etAAYpKyugC9VhY8HYrDmrA6FAEg0cj69W/TQOxci35ui
	vY72Hz2K/sHCIXCJs1fUclIRbAn9CWzyhg5Ok8v/FptJfMXqQBI1n0wuuHi6+NBuD51qBq9GKPj
	Yb9u+dUTAQLQRfLFamiu/d+oNwEqptuqG+Z1ltQA/bX/KG/0euKelS7tZsxByZoUd723hL/v+Zf
	3Apik9ZxQ4kWbh1u8TlG3metZrX5oXss3HOKHaNauvf/1CvwZBenes7AWH3tlPNfQf5xBX2y1ZL
	dtNA==
X-Received: by 2002:a17:90b:2d10:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b8e05c022emr1527584a91.13.1797087318784;
        Sat, 12 Dec 2026 06:55:18 -0800 (PST)
X-Received: by 2002:a17:90b:2d10:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b8e05c022emr1527564a91.13.1797087318328;
        Sat, 12 Dec 2026 06:55:18 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm5167941a91.11.2026.12.12.06.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:55:17 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 20:25:04 +0530
Subject: [PATCH v3 1/3] soundwire: qcom: use the current PM macros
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
Message-Id: <20261212-qcom-swr-system-sleep-v3-1-b4d5d0237c39@oss.qualcomm.com>
References: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
In-Reply-To: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087311; l=1933;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=5eVhY9QzejLbhfxV0+tpoFNZIKMfox93t/XtCnfdejY=;
 b=r4NUddTAafST/vBWamSYdPNYFJHtFGU02Dzq5XBOsRD2PJ4m57Dv5ezFusfPyV1VhP8FJWCTz
 FSlK/frbOhUCfZXNtv49Pm32I9Nph1Lxl2dxpdQZHO90/4JCTuIzUPD
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1d6057 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=sDqELAsgfg7AxNR2eyYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX9c7NK1ivo0x8
 jW0sp1fSEuWqx6d2eEr4OGPvlGZYbr2vRMXtJ/rW53FstGS0zSl9wj2kit0anITBeJUqsKBWh+O
 RpcgvegrVVRyi/7m5OPKdjD/AKTHg5jVfOo2EqnVncNcv9p8xJikd4WkdKguiZzxMSQJXwRrAHC
 qFFJEEtJkUUv233OihqjSOFs08774gn0FCDt+4rBgMNh6vyJTd+0DhPnyI5jUfY1ht+okRSvYYR
 C3/XSh1Lx1bmS/a8T9tRWy9bAVBGm3o42neqvmZ1uQ7WU/wFKlaqJDO3O+tVtmaiVQzmTtwQXJN
 +6LF2MCtOOHYj+3mjSbDJx/bYIMnG2jkluSVf2Jr6DgThoU0HOv40Y7HnN2Fm2VEllXX9rj3itT
 YHjIHw6gb+WIP7+CUwTm4WUgiiE/d8Zh4YNwZUc3oMAKhnpj1SSCzFxDFIxyzAj2WSOv3l0n782
 Mf+WWpV/N1ggQIQYXgA==
X-Proofpoint-ORIG-GUID: yWlWFBxqmC3v6ASmFKv2ObHB6BWKaBLG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX0JzWaUdY3i2j
 24HF599mv5Z0bAVAZDCAfuAcIIPFI4l0mQhABGKjrC5WpmFi8F7rsLyFMminp3sT19KxUvxHKs7
 rOVsncMp28jTkl1vErxwkBOgML5Dbdo=
X-Proofpoint-GUID: yWlWFBxqmC3v6ASmFKv2ObHB6BWKaBLG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120059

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
index ad28a0fa345d..ef4fc95cc4ac 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2076,7 +2076,7 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
-static int __maybe_unused swrm_runtime_resume(struct device *dev)
+static int swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -2154,7 +2154,7 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static int __maybe_unused swrm_runtime_suspend(struct device *dev)
+static int swrm_runtime_suspend(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
@@ -2203,7 +2203,7 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
-	SET_RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
+	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 
 static const struct of_device_id qcom_swrm_of_match[] = {
@@ -2225,7 +2225,7 @@ static struct platform_driver qcom_swrm_driver = {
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

