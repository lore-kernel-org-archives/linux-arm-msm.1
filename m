Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087323;
	b=aEM6/cTEzAXhBOKtwbwGQ1eUWASwCm8xAx6aeoaNuvj0+S0q645cXAjPiGzmH0uGdGX0
	 QqwnuykoaqB5dru/EAnf8UV3NRf7Yiorr/WNfXeuxqBqmkQIRFdEEefhMJtkUhuhsqA7J
	 dyta8/IZMDk/FG9NTYnJlm5RFENAUT0Dpa4mI9u8U5GhkN1S665M5PpHH4w6sSF/uYOj0
	 vRO70p6j1G/0It9EZftQ7hDuY+J+qsep9jI434SWFVJwXTsAv1qDwEANY1U0ZG86Cv8KE
	 9jCK2TTC2qHO+iCmo633uNKddruJ/gRpOeQ/QALgz+D/ThuuYPCrtUJ2G1h0fVDUUUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yLObUaf7BJ0OnfNYasJnAzMmFi6rx8SoKigA14rP7sc=;
	b=3eGZuHcScJS+vjxbxE2L69x8YG/80QRMnV/Y0yq5DXUt7/Xk3Bvv1Ndcj4LnfsE2X6FS
	 NKpgEhfMZqNGdEo6vh8kECqCI+m+h6yDmZviAZYurZEZ8ZiCXo80hY4iEcmELwDlXPF7C
	 0pdtkDiEWWJBoUuybQX4E+JH3QbaDTDJLulxql73R6a7g8QTH58lTrpsO74zZjsqf+3Nj
	 L4tMynTzR+I/naXTuliuVab4At/LB4Lz/O9+1xnWox63JLFJzfhv+INvS2B+BYU81gJLW
	 Wm+eYjDF31PcPexUZRheuAotr//qdeeJ01NzP4bE9SLBjPaarZ1Nx3SCCHqzaELswsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UPoPepD5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UY2VsaBK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E6B606A687
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E6B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UPoPepD5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UY2VsaBK
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58Zpf733727
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:55:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yLObUaf7BJ0OnfNYasJnAzMmFi6rx8SoKigA14rP7sc=; b=UPoPepD5aGSKog+V
	njlZMlAEKcSa49s8PUpio9hqMacM0/ycAiSRWtcjLvim7zlNxCayAi/gO6PS/b9t
	/XbmjpzViqa3zJhdz94YEhYCNBMl1bAyyoLpmFb8vNVzvqcL1tNhej0zX1GdWEs0
	LdZDxFRXkZeeVxZ3bzCQNe/8Gsb5To9cWzKS6MGMxLDtmar7mIB75GMn4lgbA4js
	C9s7rWFSWmYNKn0GmpxAvixae2qHVbdbX79hiltjdDt6x+HDUR1jDT0Hsnku9uL5
	cvtNMyeCyKucOJ98+RYUzZRWTF9kWtia9vV4W3NehXr0aiNm2zsgLHBF+qu3ZcyA
	LmTMyg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqrwma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:55:22 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso1271054b3a.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 06:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797087322; x=1797692122; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLObUaf7BJ0OnfNYasJnAzMmFi6rx8SoKigA14rP7sc=;
        b=UY2VsaBKPdxv7Ecjjev3RS/QyWo3s55wztvnf4OQXyy+6rSUVHDqc0VMMT3RTYB83x
         2jQgMs/zZm8ToKXHoIkaeXRK4kWI+pD80CXtqlMyNiFtNjPNnlmBbBUPHS7hPRbiadZm
         iNAnMxfCH6In53y7XwS0+aH9qPULhz5hZpDzgpjaCP6y4rqnOrr2UZ9mWjzybRLh3uPn
         DOuBqABFrRVdvf0Ce0ougmBauT80PiBw24CAE3npC4tdCjMQBiN5U2fFY5N2Z0qo/OF0
         wXe/CewEFER5+b0nxDJcDIA2KH4HSD74NR6xk8zLAPiDxz5KpT91enAqzYFDlZVXV8LK
         KWsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087322; x=1797692122;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLObUaf7BJ0OnfNYasJnAzMmFi6rx8SoKigA14rP7sc=;
        b=CqdrY5VPEJv+je9KAoGz335VqgtNyL9t7SZNyFU4T2RIKLyScNLipNA+3EoJu4rfBZ
         rFZHKarb82jgyspAIR6cSj4n5pDpfCh+3yLRBuZC0MMv10T8dpubZwfZA4XZ7A9/n2XQ
         bZtfEzG9sEByS38QQs0oGapxYpIKbSJ6bQjYOWwPtaLrbKcPcVfR+R4m7PTkbOPu9A90
         aLauxCh62VkT465u6GG/QoCh+FAHR51wPQwBLF8pXzbRRNK9PvMnx+/qf938Oj//SmiA
         Rn9ByIdCNgQoLe7SmGz2/IPc7aFKi1QwkR1wjwZ3K97UhJDowo/dtOnsDGCFuNKa4CQ3
         OPqQ==
X-Forwarded-Encrypted: i=1; AL+hErGO8wSVWb2tZf9dtZUfuIs8iUO4kMax1qurTqIF2qFBK+eGcKyEYqqahJfYTDacA3PoEI88wdUz39GePmP/@vger.kernel.org
X-Gm-Message-State: AB4q+uEyiGvU+7BYLzIZ2Dd4GM2syMfuciIh1ZBGe4xWSuAa2plwM8ei
	5CNQCcInIkFmFhwQqmzdkVHObmWoZ/pb17YAvh47ZRw9MKpk1rKpKtgNMr1x/kz+2RPMNzBgs+K
	TLc4SKmyX2nX6ulpr/PV5JjQrEqa/a3/ADHK8YaWcp1GushDZtM/A/1bY8oLmUVlJKIDa
X-Gm-Gg: AZFdTZfkGAKTJ+4A8u51u3sODdhOEjKOJJAgZj4mdAIQ/m6jT7c21ljmDaD/fY0b/7F
	nNcyJuzT/0GBE6kLayEyXw1y3RQjkA6yLMXugvUuHUbBMDWje6+aGsvxanaXFLnUWlA9oq12joz
	Pm/K9VzMEpaVmvuB0Ls3EX2MjEX6OtvPn7L3IQZB10JgiXTCctCtNXeySYMZBVvd62NYPA5e5Is
	P+xxK/LeWZU9c07MqiGXtSZBaLdSUsQJ0InsBjPecDBC5V28cC72evt4DPFCS5Cr4BJC6bWo1H1
	n1W61roZV+g9RH5EuLyklpzZ1KVZho8SYpXivmBJJnFlFNKeEkKIV2AIGGk/kE5AK6Pprr6wuZr
	NGx1Ra7j6aW3Ptml6ldQRO0t0cbybvqphjHwWv1lV/0H800rnoKTMIxRuNEcH3iz0U0HJHq5jpz
	jbIg==
X-Received: by 2002:a17:90b:57d0:b0:3a4:b0a1:c7ed with SMTP id 98e67ed59e1d1-3b8e0647f8amr1532883a91.13.1797087322114;
        Sat, 12 Dec 2026 06:55:22 -0800 (PST)
X-Received: by 2002:a17:90b:57d0:b0:3a4:b0a1:c7ed with SMTP id 98e67ed59e1d1-3b8e0647f8amr1532874a91.13.1797087321676;
        Sat, 12 Dec 2026 06:55:21 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm5167941a91.11.2026.12.12.06.55.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:55:21 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 20:25:05 +0530
Subject: [PATCH v3 2/3] soundwire: qcom: unmask a wake IRQ masked during
 system sleep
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
Message-Id: <20261212-qcom-swr-system-sleep-v3-2-b4d5d0237c39@oss.qualcomm.com>
References: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
In-Reply-To: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087311; l=2115;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=IiUQ8YvD0u2+603Mlxu2ctfja4WGrKkiiC/PDHYs6N0=;
 b=wI7pJtwdifDmBPQhhDOcejZdefA7ej2b1mj6IzBh405sGCXzQWIxCVkpBG3TROATZNgeP70LA
 11I/8umpp9XAfA9yOY0sfotcBj4kUu26HZCuZ5Vwzu32n638ENRs8lW
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-GUID: M_ekL3ts9HNj18E5-GHbm8Rl9j6s9zI8
X-Proofpoint-ORIG-GUID: M_ekL3ts9HNj18E5-GHbm8Rl9j6s9zI8
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1d605a cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nQz4wtB3UgcyMHmUC5UA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX+ttzTy4xHXQK
 71DmcIch3ws7G4JHg8K0CVoAOCcvqeQezbbkZROxRyRtx/cYMt9AzJl99OMqDrJ68b1W5tw17Oj
 bvc7APOzVaYTbh/BLp5rHO704cXY/BA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX9qQkr7AcpoS8
 qxHX/9Efv1weKceAfKnnb/BTkeLAjl6ys+EcD2wGIbT4OkldHzNJDAFdmVe7DIFoOdVhDF0E0+R
 RBNlrhnn7tTbiX4lEknJNVoHnPdrNtIH9SNN9cyNcmvYqGj8h5BiT6Gwa26OMXnrrMLLoMilOZx
 0zG2dwkGSjH6nvxpykMw+k/cPG2bZG7sgB94bzZ96bEc7Mpr0Jz4GB3s7uWxC0OmSPfT5k0QyQn
 5dadkKjavgA+DUfjJWQWWWsY5h1MjQUZGFgW26JYotK3N4OyKIsBPblZqq8RjoZr1lYwPVypttZ
 yz4WQpKOy5mw4Kc2QkL9x604lOh5SX8g2QzSkNb1/OE6DT2+jNq74kVbJ5k57K10uKA/KF8vt5G
 wnVUUg0TPl5SbWviBXI3TWd7V4FJKUdYNe5uoTa0nzabSRsQwhQjfn5QyNFz3oaqVIeuqb1Q3M+
 Sc3pYiDhAPgsaEY1e9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120059

The wake IRQ handler cannot resume the controller while runtime PM is
disabled for system sleep: pm_runtime_get_sync() returns -EACCES and
the handler only masks the wake IRQ.

The PM core disables runtime PM from suspend_late to resume_early, and
device interrupts are resumed before resume_early. If a peripheral
signals a wake while the controller is runtime suspended across system
sleep, the wake IRQ fires in that window and gets masked. Nothing
unmasks it until the controller is runtime resumed for another reason,
so the wake is never serviced and later wakes are missed as well. With
a WCD93xx headset codec on the bus, jack and button events are lost.

Add a system resume callback, which runs after runtime PM is enabled
again. Wait for a wake IRQ handler that may still be running, and then,
if the controller is runtime suspended with its wake IRQ masked, unmask
it. The peripheral keeps the data line high until the bus clock
restarts, so the wake IRQ fires again and the handler resumes the
controller.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-240601@kernel.org
Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ef4fc95cc4ac..fdea800f3a4e 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2202,7 +2202,22 @@ static int swrm_runtime_suspend(struct device *dev)
 	return 0;
 }
 
+static int swrm_resume(struct device *dev)
+{
+	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+
+	if (ctrl->wake_irq > 0) {
+		synchronize_irq(ctrl->wake_irq);
+		if (pm_runtime_status_suspended(dev) &&
+		    irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
+			enable_irq(ctrl->wake_irq);
+	}
+
+	return 0;
+}
+
 static const struct dev_pm_ops swrm_dev_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(NULL, swrm_resume)
 	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 

-- 
2.43.0

