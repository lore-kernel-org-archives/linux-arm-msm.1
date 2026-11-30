Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022846;
	b=HzEpCB3xknREdLEzMcG4JCGqJggqx/71G+KeihND/Z+/eJman8rsSPc3IHiaHUR9B44o
	 wCjHOC+XbBBHYA6fdxwq2R9Ym4zkEKWK9cZumnSRSMsOpZ4tndwyBuGEfstB7XmIE9h5/
	 Sn0RkhbWnp9n9BWaGDJ3c1nLeSNJQaONVeT0c2gTCMsoozMn15g8BE6z/UlzxcQI71TWM
	 CKmbLkWX+YcRX3OV5vilye+TzHYXE8tcfBt1u0z+JQSyRe7yt4l2HbK+Pk31rgZhisUUw
	 ve/3zzYUHPHP022RW522zcJ5fRWVGr3GJTuyLPA43ByHtap2HSIc0ZGx2iyh1b9/JyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZUOnL/bVwFvD5uoxdAyOINCpn6NMtzj4PdyszKy2j6w=;
	b=rF0CYA72m3dQNvuEly2DXW31Na59s3jvs1KeDGX9m8DmyBgbZ6yxtoOGKjcQvu8LUpKW
	 2TZjzete7P1+/wQLDe9iuf0g9gOXvkeKjY+xmK8/3auSGQbFXXc4ZvJCjVuQ7BmnFF2rk
	 LCyHHLa5irKysilCbwRMYbO8Ijb202VjcCPbvvLDUVhpjFrcmIu3XZBGcbk+qjFS0H+ZN
	 YKDq58ZN/XgZhFbI3PGAiXs46d29Xs4gXBmKYUHslZi5FCC/V4mpwSf4OgdfGn2kF/7Jo
	 k00ZSCZDJX4zOXkGm2KOBX60DnkzeDYl98UF+r+CP/AsFIho6o+LoxAygdx68JUFVFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJT8MvL+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LQarJHjm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD92606A330
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD92606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJT8MvL+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LQarJHjm
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GdcS1808772
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:14:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZUOnL/bVwFvD5uoxdAyOINCpn6NMtzj4PdyszKy2j6w=; b=jJT8MvL+hgupQ9Bt
	xhb9pOUbIUBAglVsoky54YuMHtsEyVSO58Cwi5ANUrqL5tN+EDa/rcJGRFRU+0Eo
	1B3YCBT9ygSNtvbKrAvL9hkjcUZD/TzzXRtH1Lkv2jkiKbcP3K8jCwYLaFRh2Qjp
	Su+EvFviHux4xHvBLtouLV8+3oWHs8ceHzg4HzUqPA3gqf4Oao9t28dMNBdivpW2
	nytTn/9M7oWWUx7DrtcGzTUk+DPdPeM7tTvex5bVTHsUWcuOQfFyeiF2Us4XYrY/
	+4z9ORI9X5kUvkIme4Kt0WTodqsbcvp7spUX11wxiUc6wC7XT0EQpnu65pzYWx2V
	RwfAxg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u54tp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:14:04 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-89e05d31e54so6924990b3a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022844; x=1796627644; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZUOnL/bVwFvD5uoxdAyOINCpn6NMtzj4PdyszKy2j6w=;
        b=LQarJHjm7zKjU0Lyj9y10S/S3RLmgMeoaWzBgOtFmLWkc2h252iJhvOgpHq0Jf9H5v
         ljVO+HBqI/q1ZXx0B5qm+c/7F5+6l7dQFIonEbFBVhPR57qW6gWWhb/dblMnxU1PfShD
         TUPqD3LFBTCiFE4LpztLCj+92JKmZdDXzjPd5RrIvaCT97DqpuQ5/K6gTuDz4bLKpsFD
         Em0ToXUaghiQR2slXlKRgpSA64sFbHogAqOhPi0ZeHhrTWl+BWE7EKusXpzCBBCtrtFy
         y/6euqZYaV0OGETX9tTk7K5K5qJ3DuR6PjedaCiMsGrQbYDw2SN3swwgYW9DKZ7ao0yA
         qm5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022844; x=1796627644;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZUOnL/bVwFvD5uoxdAyOINCpn6NMtzj4PdyszKy2j6w=;
        b=2oskx/L2WSY2X0T8lF/4tCSXZd3x71dZPShW2wahxUcT9Eq4cMxftQfb+gTfNVcjPH
         NdxvUROrdoXrruu49pGA3h9S2fUdzoWROzMAq4iQmr5pfkRZ0w5UREkvD6w4iDHKdsFH
         prrwq4EQXEsVU4AKMTLLIRwZCT9t0y6BZHfrde7BMQu1CbilFGl5ErEu319vcNsR6wYH
         OajwzVTNaM41uodOL79volHN1bUdpS3WwNRCObLO9M5n2sCRACVSoFSr7b++55qhiZvt
         KFygacb81W0GFXFMsFX9L70ai03LPFX0yQhjnkLtQRI+w8Uot54VxTZiafzfoUDwStOO
         E1Ag==
X-Forwarded-Encrypted: i=1; AL+hErHN0isgyhOPs6sP61h3Ev+rHxl1igEf9CsVB8/OPWPOzPaUSZTTtPP8aomzK4aNuXqoQNmu1MQ1qKQzv5yo@vger.kernel.org
X-Gm-Message-State: APuU4Z9XVLv72NyJySpkwrLef0UpuibAFzMOU+hhhMvW6h6a3A6y1E6w
	5C1f9ftJXgP3Xz5xPERcNDOaGn272o5Dxx1VHkcQLO99OapqzPgdNW5nICTvl+vNc5lEiFt7Dmy
	+0yCwu0dkBCx3wkADXuoqCx2hjibKsXjeFXfhOA2gr5falnWRWj2+eUqWdkvKU9mTkiPI
X-Gm-Gg: AZFdTZcjIh7JMpoUPBRKkIVVNcO7b8S29mcbPADyV6EA4V0fdokTrL71suG/O1Bkm8u
	hm5f4ZuHcdL7ewAv4wkUSfikVdt4z3zfqwH4r7JsuZFfG95yHbPv1rrBsWkzDDl1NzLkjUlHTA4
	8sR91WxOjVtsTXsGJDNqSwo4SPcD5cu4xLdevhsmRDzP+DxUcgwdDd6mIL5Yuh8dM4eeZpQd5Uh
	rqrNHR4Kwuyjun+5vd/B0bRw/8AfvpZP7ElRU5nEaLjHEXvc5str1YIBiIJsfuskA5KsDSo5JkC
	FGtXG8p1MaU74TH5bta7G+mE4PxlbMlHuK2sX0oIm/g3JbgzrRtTYM0jbT0gbCLWV1ZYKvphD5n
	bISaUBFHEV/EeCH8tj80l3Cz3YIYKIwRJ9FZxzkWcMBnS+/mQiBf78HWaZEr7C1S+BmJ1oZjn46
	rQsw==
X-Received: by 2002:a05:6a00:218d:b0:89e:7bfa:f884 with SMTP id d2e1a72fcca58-8c87bac508cmr30370162b3a.18.1796022843790;
        Sun, 29 Nov 2026 23:14:03 -0800 (PST)
X-Received: by 2002:a05:6a00:218d:b0:89e:7bfa:f884 with SMTP id d2e1a72fcca58-8c87bac508cmr30370146b3a.18.1796022843333;
        Sun, 29 Nov 2026 23:14:03 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm17660310b3a.4.2026.11.29.23.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:14:03 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:40:45 +0530
Subject: [PATCH v2 2/2] soundwire: qcom: force runtime suspend across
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
Message-Id: <20261130-qcom-swr-system-sleep-v2-2-4f65a868813d@oss.qualcomm.com>
References: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
In-Reply-To: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022834; l=3298;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=5ipUGDjj6VNPi4kai8JNLXVlNLlho2HbVK1dqWeQpo8=;
 b=MPakApUh+IGz17z0MeM2Bfou6mUShqp8l6JV7CKqGSPiGWDT46OtIE0W/ZBKjxWXyArqXyudL
 Krq2qFwT0R/BMkIymbcqmYMxVFYBu0WG5Fk/6Frk6770ZRb+8UoOl+R
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXy3RWaPymVurC
 BYhwz7Sw9fVM3b5Ek7LxW2nrsblcX6QZPQYLRtsNDqhknZgBmT/1A82Z8IbHhjQWBxxPaOt4I5s
 8wyE9mOAZvzezAYhA1xm/Wllu1abtOTSpBG86DL4DFHthMsA93XAdwB4vMTkAmYGw7jxpiBhQSw
 KiSnMA13kmePqn1lWpYIdr3HuYvKWK87XDjJ64RrZv6/sMIchTv6KbwB+lt84GRE47SnRo0RPRp
 djvc3G0Z0o3wkRpj5JbP7eUg/Ynvf2bPQEb1TWlYfb63hw+24dF65ewCrpSwAuZXRovRUpLGJGM
 JLoUnD4yqP8GulH7oK8XwYZPzQNtsBxpwiQC2zOYYdxIWTEuRQwc8piNbvNbtZvA/BJRPFbdYBf
 yx7D+cltn4XrnVsggAC0mGAstGKX0N5o4lf2l22R4lZyDPx8zu4str1IVXNJVcuzaDYlsNQEgmS
 /QpMThD3mr7bjF0NiBw==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d223c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ilT1X4kAlRgrX1zPB04A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX+CmnRbIsiX1B
 Pwi34/BHlYGmhmGmPmJ6nOKL0TNVwjdH7FW90ANAihA6kVNkTtZg1ZkOPE8gRV1yk5kCxYzqpmy
 mTmKTGjxLmzg8ZlvPU6ImjXtaG+v2o4=
X-Proofpoint-GUID: qDFDA9c0KgzSHUvWy5Rp8hER5q07-X4F
X-Proofpoint-ORIG-GUID: qDFDA9c0KgzSHUvWy5Rp8hER5q07-X4F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

The controller only implements runtime PM callbacks and relies on
runtime suspend to stop the bus clock, gate hclk and arm the wake IRQ.
That is not enough across system suspend: from the prepare phase until
the complete phase the PM core holds a runtime PM usage count on every
device, so a controller that is runtime active at that point stays
active until the system resumes. This happens when suspend is entered
within the 3 second autosuspend delay after bus activity, or when a
peripheral driver resumes its device from its own system suspend
callback, as the SDCA class function driver does to quiesce its
interrupts.

The bus clock then keeps running and hclk stays enabled for the whole
suspend. On Qualcomm platforms the LPASS clock votes behind it are held
as well, which keeps CX and DDR from collapsing in s2idle.

Add system sleep callbacks that force the controller into runtime
suspend and undo it on resume. Only do this when it is safe to run the
runtime suspend path with the peripherals still attached:

 - The bus supports clock stop. Without it, runtime resume resets the
   bus and only re-initializes the peripherals it saw detach, which
   peripherals that were never runtime suspended have not done.

 - No stream is set up on the bus. A set up stream stays prepared and
   enabled across system sleep, and nothing programs its ports again
   on resume. Forcing the suspend during playback left the speakers
   silent after resume on Glymur CRD.

A controller that is already runtime suspended is left alone, so runtime
PM is not disabled for it any earlier than before.

Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 4cd9093c303d..954acb499328 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -225,6 +225,7 @@ struct qcom_swrm_ctrl {
 	u32 slave_status;
 	u32 wr_fifo_depth;
 	bool clock_stop_not_supported;
+	bool sleep_forced;
 	/* Per-Slave SCP_ADDRPAGE1/2 shadow; -1 = unknown. */
 	s16 page1_cache[SDW_MAX_DEVICES + 1];
 	s16 page2_cache[SDW_MAX_DEVICES + 1];
@@ -1901,7 +1902,44 @@ static int swrm_runtime_suspend(struct device *dev)
 	return 0;
 }
 
+static int swrm_suspend(struct device *dev)
+{
+	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+	bool stream_set_up;
+	int ret;
+
+	if (pm_runtime_status_suspended(dev))
+		return 0;
+
+	scoped_guard(mutex, &ctrl->bus.bus_lock)
+		stream_set_up = !list_empty(&ctrl->bus.m_rt_list);
+
+	if (ctrl->clock_stop_not_supported || stream_set_up)
+		return 0;
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret)
+		return ret;
+
+	ctrl->sleep_forced = true;
+
+	return 0;
+}
+
+static int swrm_resume(struct device *dev)
+{
+	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+
+	if (!ctrl->sleep_forced)
+		return 0;
+
+	ctrl->sleep_forced = false;
+
+	return pm_runtime_force_resume(dev);
+}
+
 static const struct dev_pm_ops swrm_dev_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(swrm_suspend, swrm_resume)
 	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 

-- 
2.43.0

