Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579052;
	b=BwqF+uFlVhT4wUhVSvzFYme84O3adgjxJbI10TPDwD2fu+m4V8UufA7IFY3s537TlaDr
	 pCYyeDHWjwn4GACvUUw/PZjhb3jga0mS+6vRdr+7Mgwy8srCeuWw1ChiuPkQHP/nah3Tv
	 XPESYzdJwCeZ0xqwN2d5j0/RtY8npYJPVme7LEF5RSPFo+NNa3uNWUP2nqM19JGXaT+52
	 tdBAmIEkvNjv37y3ilIQw8GpcBCvaAobLa8BrrkuOQ0gLRWORRKcNbuNzH69pUlQ+Jh2p
	 ipW40Jtw1FzNrlrdnob/nG+k1X/QtWtdCWAnlO8MFWxvVYT2a/HpeuTf1dtg4QbOTuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579052;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZyOILbJo2jYpA4jI3Hm1JnuF0kxH4zUBLFepX7P+lgI=;
	b=0v/uPrp8tRKxId8aeSZIVawFiezToWBOzss/Xq5GhrYYlpzXNpTDKFpTkL8RDTSjBknW
	 oMM9C0M0oCcfitAfKKPsPYhauGdt0nJkxXbPxODx7Rd8GKu19waNZJC6kll3cKMvxt0LZ
	 SKyGGULmchiWDicjIdlsMx/wGvDrfPTyt+rJiPvnQjhz5vM5b7E3b1EtDpUjpoWDnv9e+
	 3RuyfMpkeyuOyPr7rgktgQ5rU8uQZnHL03HheUwmLZFm0kX5Jn4RXoGY3BczoqZrO2uiE
	 uyH2fe3qVg0bT5d7nxIqN6xsn/nxFl2t/IXm6kw7iuDu4W7VoHGX24fpRrHgA+ZDIwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kjAJxVhj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NWWs/hcP";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE836606A333
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE836606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kjAJxVhj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NWWs/hcP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PvJq1844573
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:30:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ZyOILbJo2jYpA4jI3Hm1Jn
	uF0kxH4zUBLFepX7P+lgI=; b=kjAJxVhjAbb4gj9Al5j/Gc4KjH1CHlaAyWfZCE
	nnSxs1/zQzDmyQXsMkdIuTHia0flVRtN2/fkbzn5useeU5HK51FJ48IkQIXMZxOU
	dylaCgN+amHdQ6q9bwtg/TJd/yVYRHm2HjoFRkAS6/XxfKuIrGz+8irM7YmELcIA
	v7NoB4hAsRlmY68FYZbjlrqVZ9Ie2vxG37QMI2ZSVdZqgFTCeCwiNLUPkcKz9tgh
	vMjTHzEYF8qynQrkUs2H47AoL4BaYyZX9fOUYjT+TbsIw5WVC5pDABhRdnXYhphJ
	7VGoMUP36a7v6CA3yopxErairNdtjeMWAY/8eZnuPIL8NPAA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp08hs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:30:50 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03a137f6aso16771705ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 23:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579049; x=1798183849; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZyOILbJo2jYpA4jI3Hm1JnuF0kxH4zUBLFepX7P+lgI=;
        b=NWWs/hcP2wmcvAJbolkfZHtOgKgi8qJRNZae5x2WrsDHsX/OdtCMqRhL5bTnbhwmBT
         XBYAa7u5C3Qw9FWW8FWlyOV6X+mHtmgV8pYGdS5Ufcy5kUVzemYV0ECa2JnZC4NkfqZ1
         fkYk6sMzO4oPIw8kVihM1ipX8N2svT+zWBLngmQQ11blimy2kvrWw5Ae2uZ9U0vVQMly
         i9Wubr9QQkQbVVmp481Il0JcFLcsIfbpQ3Ppmr9+PwIomRDUyG9DUMFIuzBdrl6m9LO/
         eopFDICwyJQNng4b9ESO6z36LUi9b716URq0lT15sUzUg0/4hk/Og98KPEv57yAMHr1m
         6PGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579049; x=1798183849;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZyOILbJo2jYpA4jI3Hm1JnuF0kxH4zUBLFepX7P+lgI=;
        b=HG9uEfbKl51DkaksISJk/AeECwPmdXNg9Vu00Yy9P0y49ONyhuUmqvGNftlgfJNieu
         hst99q3QcAg9BTM6r3t+rPRU13rkyenrBo3pfWHQbVk60u58jFzRjnrcxRMGe0wqIkSC
         muGzfcCA/rZMJEbVrLdc50x6fY6Na+u6Oh/qAIrjoNMpwMiNiqalV0Cf947em1Jm9GRp
         X4h+MokPSl9YcZBv5cNmN6QD06BhTBCVtMlA+3YeRSIswN+WvRcvhwBvSlEue1EvgnAq
         R/h/+XlUqd52aOTq05aY3Lp/HszK9aXFihBIu1g3JUtfbW8ve6jLjmYNx0QvLjLzYNQU
         eTNA==
X-Forwarded-Encrypted: i=1; AL+hErFwIxNYKC9Sktdi8XlXSxPI9RZu0U+DWsBZ+gSanGq8Dvsr9o0iOO8gh2LYW8LRsBby9ktofTHup/QsgWsU@vger.kernel.org
X-Gm-Message-State: AB4q+uHn89MVq3+4YnXbRLtDKj7RRpYAimb5RGeIK5F6C9j83ErEPpWz
	viq29PTaUmLAMzMGJDC7ckkvdfJfAxlAk6PVd3nVq1wDluXDLwL4fK1NEJ/i0bdWOcy3Ii74iVI
	PNm2dDcVOP7cU0ePNCveeXXgT/uKa9a9tzddIKReP9fiNRm+2gTB48IMOnAmNRSdUSiD7vrLPCL
	8O
X-Gm-Gg: AZFdTZeCALc56ateH0rxBk2ooc9yzfpDL2q2uE0vveSSDLNgOMWGi81fFym3LlEqYh9
	G03DTyL2BM7R1b8aqmhYfTuWKlwnd0x3/Yj2RyJgQ7Moca/+hG196sd8EhMlRZ0SyGY1nigdp3j
	Cnpxfc79FsGDukz2TbSUxgshJ36MS5MdUGqV+Vx/bvqW/eSEzI0jwvhKZls1A2t+h6JAv81nbyl
	nis7tpwm9MBmRTjDhRXOzu0mHCx+ZZJ3yvHJq2FWyjtaMoGm07t3cq8Dm+8FoZOp8+qjxW4Ho4f
	c4IVki/VzMYwX5muRnCmtuBcaHgEUow5X4mT6W64N4L0V52OIUuvF0OsVMUFnLfUsFeWmiRaS+/
	75NTpa3CYb0r5jz3S2ciBGhUTpu5OOm1iPrzRTiuc/7M2JnCsbgvRsL6IA/fJFgI0WdDJPTcrx1
	IknOfLb2pJLJumSctKog==
X-Received: by 2002:a17:903:1a2e:b0:2f0:ea76:1a19 with SMTP id d9443c01a7336-2f549276161mr39184865ad.54.1797579049172;
        Thu, 17 Dec 2026 23:30:49 -0800 (PST)
X-Received: by 2002:a17:903:1a2e:b0:2f0:ea76:1a19 with SMTP id d9443c01a7336-2f549276161mr39184565ad.54.1797579048679;
        Thu, 17 Dec 2026 23:30:48 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm52949905ad.25.2026.12.17.23.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:30:48 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:00:33 +0530
Subject: [PATCH v3] media: iris: Fix VSP clock calculation for high bitrate
 streams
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
Message-Id: <20261218-fix-vsp-freq-calc-v3-1-6a41798f758e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIABjhJGsC/22OQQ6DIBBFr2JYFyNDQeiq92i6QMVK04qCkjbGu
 xdsmm7cTPIzb96fBXntjPbolC3I6WC8sX0M9JChulP9TWPTxIygAE6KguHWvHDwA26dHnGtHjU
 mspK8rEqpOaB4Nzgdoc15uX6zn6u7rqckSkRn/GTdeysNJHE/P9/xB4IJZpRRaISkgsHZep+Pc
 9zZ5zOPA6WaAH8Rgb1HA0SRFMAUPzaghNgRrev6Ae/ScM8UAQAA
X-Change-ID: 20261005-fix-vsp-freq-calc-19b967b79e62
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579044; l=3901;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=oBgscqY1ZrR1y1OevMWEpwYmdxyHZVjYalMaNbnBtfc=;
 b=cCtBPDstzrx8uwcdmZqkDaUkNVnYN5jZMh80tiRj/7uhjOjTac7ZPZzAmvWLsyOsjn/rSpYoU
 h6vfp55K1LFB/0sTyDtYznbqGXwKcvNUEuQcuM7v8fuidA6+TigUnEB
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-GUID: tg0AsuH85AXnNuvth7kO3wEMaPUml-TP
X-Proofpoint-ORIG-GUID: tg0AsuH85AXnNuvth7kO3wEMaPUml-TP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfX9d08+Ef2Fl9m
 jKqk6Lm29IN+hT5SMcV0yBZci4IUcdqsKsXQmIoC9vUW45KWCf3mobDayqwwkuzNoXgWZhjy4Io
 FFDQbOxEG7NE9A4QtzjuQSzfMSp3wZN2Gzi0h2/vqqNoNW4S+6uBTaN52AjVDYeRfZieEZEOU0W
 nifxQyCm0s3zYoNrO8e+LFa29LkZLbJUow0w+mTmCAS7WJnxbpjPJaLtwOA2m7+w5NZIhqq86Jx
 nbPMiBUIiridfCHkh+Eo3yeRC/fxMc3Hlm7ZBl1/PTRUTgQ+V7woqgzNmp53PDInv4c7h7zP80m
 OvtJf5MyH4cdeScYOcJLNhBemlpICQzNZb/WoB5ZsqTufYSEJHwGMsE1X+1KmgahVZp1IduTtEc
 CafOvoK0ho8O5ORZlo825yFFJ3eFYv0CgNczDOsGBcUFFitZ9JkvMUC1g25mTy66uhbpAu8TGhc
 UGNS3J4sUjhJxFgo5dQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfX3AlwE1Nx+dKX
 IlnwSq9NHmADy6j/f2uRedRWSpcQxnXGhao16yCjypBuEPvobaLydL8+rmedfV4QYHQJpjK5VH8
 9Yoz14xwutFLff+plqhsbMA7PIzeqrk=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24e12a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=F9NpsRl77teAfgbx1k0A:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180029

Frame drops were observed during high-resolution streams decoded at high
bitrates, as well as concurrent decode sessions. Analysis showed that the
Video Signal Processor (VSP) clock requirement was underestimated for
these workloads, resulting in insufficient clock scaling and reduced
processing throughput.

Update the VSP frequency calculation to more accurately reflect the
processing requirements of different codecs and bitrates, ensuring that
the requested clock frequency is sufficient to sustain the workload and
prevent frame drops.

Fixes: 82b96a8d8d6e ("media: iris: Move vpu35 specific api to common to use for vpu4")
Cc: stable@vger.kernel.org
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
Changes in v3:
- Replaced magic numbers in the VSP frequency calculation with macros (Vikash)
- Link to v2: https://patch.msgid.link/20261125-fix-vsp-freq-calc-v2-1-9825a64d2a88@oss.qualcomm.com

Changes in v2:
- Used the configured bitrate for the encoder VSP clock calculation (Vikash)
- Link to v1: https://patch.msgid.link/20261006-fix-vsp-freq-calc-v1-1-53532d893852@oss.qualcomm.com
---
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 39 ++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index f277120e80ab..f077afcbd129 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -31,6 +31,12 @@
 #define UC_REGION_ADDR				(CPU_CS_BASE_OFFS + 0x64)
 #define UC_REGION_SIZE				(CPU_CS_BASE_OFFS + 0x68)
 
+#define VSP_REF_BITRATE_DEFAULT_MBPS		150
+#define VSP_REF_BITRATE_VP9_MBPS		70
+#define VSP_REF_BITRATE_AV1_MBPS		100
+#define VSP_REF_FREQ_DEFAULT_MHZ		480
+#define VSP_REF_FREQ_AV1_MHZ			533
+
 void iris_vpu_interrupt_init(struct iris_core *core)
 {
 	u32 mask_val;
@@ -454,9 +460,24 @@ u64 iris_vpu2_calculate_frequency(struct iris_inst *inst, size_t data_size)
 	return max(vpp_freq, vsp_freq);
 }
 
+static u64 iris_get_vsp_ref_bitrate(struct iris_inst *inst)
+{
+	switch (inst->codec) {
+	case V4L2_PIX_FMT_VP9:
+		return VSP_REF_BITRATE_VP9_MBPS;
+	case V4L2_PIX_FMT_AV1:
+		return VSP_REF_BITRATE_AV1_MBPS;
+	case V4L2_PIX_FMT_H264:
+	case V4L2_PIX_FMT_HEVC:
+	default:
+		return VSP_REF_BITRATE_DEFAULT_MBPS;
+	}
+}
+
 u64 iris_vpu3x_vpu4x_calculate_frequency(struct iris_inst *inst, size_t data_size)
 {
 	struct platform_inst_caps *caps = inst->core->iris_platform_data->inst_caps;
+	u64 vsp_bitrate, vsp_ref_bitrate, vsp_ref_freq;
 	struct v4l2_format *inp_f = inst->fmt_src;
 	u32 height, width, mbs_per_second, mbpf;
 	u64 fw_cycles, fw_vpp_cycles;
@@ -484,8 +505,22 @@ u64 iris_vpu3x_vpu4x_calculate_frequency(struct iris_inst *inst, size_t data_siz
 	if (inst->fw_caps[STAGE].value == STAGE_2)
 		vpp_cycles += div_u64(vpp_cycles * 5, 100);
 
-	vsp_cycles = fps * data_size * 8;
-	vsp_cycles = div_u64(vsp_cycles, 2);
+	if (inst->domain == DECODER) {
+		vsp_bitrate = fps * data_size * 8;
+	} else {
+		vsp_bitrate = inst->fw_caps[BITRATE].value;
+		if (inst->operating_rate > fps)
+			vsp_bitrate = div_u64(vsp_bitrate * inst->operating_rate, fps);
+	}
+
+	vsp_ref_bitrate = iris_get_vsp_ref_bitrate(inst);
+	vsp_ref_freq = inst->codec == V4L2_PIX_FMT_AV1 ?
+		       VSP_REF_FREQ_AV1_MHZ : VSP_REF_FREQ_DEFAULT_MHZ;
+	vsp_cycles = div_u64(vsp_ref_freq * vsp_bitrate, vsp_ref_bitrate);
+
+	/* Divide by 1.055 for VSP FW SW offset */
+	vsp_cycles = div_u64(vsp_cycles * 1000, 1055);
+
 	/* VSP FW overhead 1.05 */
 	vsp_cycles = div_u64(vsp_cycles * 21, 20);
 

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261005-fix-vsp-freq-calc-19b967b79e62

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

