Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408738;
	b=sDv8LwyTByBtG2VDou+sESkviCtXaMRMBxHVwjQeasF5M4KKgmhVcKQ3mKuct/sntIzc
	 MSr2M7cApDUyAIPFtpFCz2dFkV8IuKuCQeWvrvCWlDni3b3U5iRmweEHbLcj8iPTl7dc+
	 TG8vUXYWTXgR3GxmFyY8b2t6TpNrNs2x98ihqQ+YxZ4JjpRXdgXFperUcSjqLigY+yR0e
	 W4c6cvxXKGOvTcHhXc+rHRELhfP7y0Px1VFWeg8xXhUvuZMloYV8asxmLAz2vRz5LGsw8
	 a1t8He4q3NE9SaopPWSGZEusmlRXeuOLhXn+3OAacfkLzRalLtGv1TMsZb2jJ9RfLZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=39frgq1ZNTfcO+V1uotJIhx6LkN+qMrsAdF+TT7B1ZA=;
	b=UncVFai0hyNOD4ryUzcQe+2/7MuUadCb9w4sXR6KLpAISzKRKyHukzg6Y+mE/j+KoLiQ
	 kRCiyVysIHCR2uNavar4SoGt8tjH9P9diIIzM7SLIrPLGlxRTwCbuK0Iv/B8XzPNMd+pn
	 hv9axkHGjMT3u91vNgqi3dC5liK03ItPloWn9+tC+dSclKy7W9JnNcExDd09bjL57FoW/
	 F3FyrEXgbbZhU5qh+B69rToC+SXYxEtEMeV1GPFNC/z5c63FI03yQn5iSId5xNoKdpLNy
	 TRiHtbUGA16YPQgy371uiMHZWD6ndHDYUEmwxiU3RErvdfeM4oevmM0YChrrwN1qhrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P63IHGXx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1tHvH16;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55220606A68A
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 18:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55220606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P63IHGXx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1tHvH16
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6ruf1717287
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 18:25:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	39frgq1ZNTfcO+V1uotJIhx6LkN+qMrsAdF+TT7B1ZA=; b=P63IHGXxh4Uhk2ff
	FlPAkvP7HyZf+jEP1d7ehy0gBzEQxhfAeAQHwJhVpM4wOn6fYWhPPDWDbSkILliq
	+yLkiiPfMxZi+me7OFRoyJjEZLs+cWTCoiKYl1zrm9XzGlTYejZHQyAFks47siKI
	D59XG8pvcn84zredoPmRdwc0M5I6ba9SPXsGg36M4jS5HZOGZ5tQpd9A2hJ+LlMm
	/vTKe5ei8fncWTFhT8EOSnJNWdT5OtIoIC1qRtudZfFOStvzF7ZJ8PYSRVMYcw7U
	fOLqTKCRY98BHXSGhNV8B7ONxrtrgCb/k6TVoBwhOFizCnsPLYVpJvdCB1/hGBmU
	S10mmg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ptfk7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 18:25:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495c71055bso251233685a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 10:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408737; x=1797013537; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=39frgq1ZNTfcO+V1uotJIhx6LkN+qMrsAdF+TT7B1ZA=;
        b=Y1tHvH16YivJR25Yumf/jSSTGuZXi/fbcpF0hBuhD7kXoJc54PvJSVMhWI4KWDAuns
         ctgV7ThBKefv0Eznqgfsj1mvcRF5yfAk3JuzGPORwaC4hm94R3BohrNMjB/kcjMuTX1i
         qcFowcle1R3GJHMKMFI+KHKJ6ggEf8p9OkaCTgnCCC+IOMv27OqxuvLFOqBXpJgLCwdK
         sywXhLTS6hywUIaGlAJEUKafbmQtjaIBEh88l/BI3PnVCq/bTRLvHIVBd2aKMwizQhz5
         X/FOp6gv8eXlZgVf+1oqsotQO/0cKGyfXV3ZB85fQyTc/ebxLao5V2i5+doM2kiwinfQ
         rnhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408737; x=1797013537;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=39frgq1ZNTfcO+V1uotJIhx6LkN+qMrsAdF+TT7B1ZA=;
        b=u1ya1LnQZCsz5lEa0W88sotvH6+w7ythsSUYYaa8zS2UXaGewOW63untYWI1fXyK+E
         FmpCx9za0DfyR0PnGMnQPgFcBem7xjiPTqB2dwylYeUUW1drKzO071BTdQtPRJ/grXZi
         PopNQ7Ifxp3/ElsxxtUANxih+e8zVFTToJU9QN2yQYGiQteC0QPYXvsvHehj46PQeOiT
         byCNkb3DtJo6TKjKNpycsS5ulkpyOnxRjSeWvg9lTY0QV1FEQvBSFGIp16KplG+zR+Vn
         anBLFT228U4ewxbViBL9lucDxt6lMw3SooOuoRWjluk+nPc/OX8eRsV46CYZ+JSMrvVH
         D5Lg==
X-Forwarded-Encrypted: i=1; AL+hErHgs9otlJQhjLiicmesrPnMgMifW1Nn8+tODRe0nnK4+znosHUjz7AVdCAUptz3NAqH6M62IgIPA1fxLI89@vger.kernel.org
X-Gm-Message-State: APuU4Z9pQMQcUJtG2+7wI1/sWzHO3O+LwVE3w5MJ0XP+RuBV0UnHd4hN
	3WHGTnpwv1OFbsH1zDpAdKEJ+QcKxI/XUV4/pdZwP7HqTLDVm4dbIADrA+esae9NtNYAa6n7Jue
	nv3DTUQeQNJlERmYe9ynU3y+xP7a/lwcT+A3ipY08pzTdhOgTuHzpa5t0XVxMIOH48ACo
X-Gm-Gg: AZFdTZdlDS+vtN0Z0v13anVYvDflJ8i1eXcea9gWUXFGg5GICMAMOBPjeej/EwWYEl/
	L/6jnyyFxUiY2XhcwptPW/t0gLtGjQ+iEZeQON+Aze2htfeDwXAy7Z4VlVGxCnj3EaRWtrc8Bik
	B3gCv/25eKNUaRNosGQsuIBhPtR19ynSlTTkwRW8V2VdJGtA+6VvBV+/kFtxuZvSq/Blep+CL1m
	RnxYvl2tUiOpY2E9ibrSNvor8QiipAOpSjiRlKP8MZHZ7Uki8Waq4d0RVZ01cJv91PYeFVPUcJk
	dHEq/lzDxHPQSWidKZMVYPTzriRSFmjDCW8A+01nCp0b6op5WA9OcmPMnmGGHooJSB4KabsF9Rf
	nDMk6yAUUVvmsEt0xwRxCpcUCQL7t0r6sXOSkSaktHRgV58ZLC6mcZvRQyZWpvmGg+3uZlcM+92
	YcS601E/lNXgk+3IkOL/Q78zUgvk+gBaja9M5Gh8Zb2vCyVzEQs4ucCg+nRK6HPw==
X-Received: by 2002:a05:620a:284e:b0:949:8639:ee6f with SMTP id af79cd13be357-94a827f82a5mr466567685a.46.1796408736544;
        Fri, 04 Dec 2026 10:25:36 -0800 (PST)
X-Received: by 2002:a05:620a:284e:b0:949:8639:ee6f with SMTP id af79cd13be357-94a827f82a5mr466561385a.46.1796408735884;
        Fri, 04 Dec 2026 10:25:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:54 +0200
Subject: [PATCH v2 13/13] media: iris: add VP8 encode support on Gen1
 firmware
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
Message-Id: <20261204-iris-vp8-v2-13-462f9b48d246@oss.qualcomm.com>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6300;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wXlsNwhNm6/530joee0B0iNMQHesY9k7Fr8xoydomSk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrEwV4/GZlk+aH9+U8QHR9oPeRBBM+L143iC62S
 RftFjOiupCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxMFeAAKCRCLPIo+Aiko
 1dJXB/4v1/5a6a1TuYI65fJj/RE6BeRQSEiTU1kQfP/EVKRI+NxDmKvDFHCQjkK+xST3JN+h9rX
 s6fiBGAIsAvAVqyReykaW9p+G8nJMfCwp2BqaFAD+/n1JhrFmjFURDecd2MH84rVXjo/ABExkhO
 sBprfp5pZ80ySthOA9OPLRykrCGQz2IHw3QnwKK0RHbAnzwLFtlg8WNd8FU3uzNe7T0dlMfjAcY
 IlapqIZsImVbGb3fAI0CcwHgNyYbgAWcbgvRVYOQN/e5uX2Lp01Hj+9b9/x4oAkofC9zLKqvl4x
 Iz5HBactuJkOlfe48UkKzVJSCTTNE7NsjU2nxcj0QJuLMJcr
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX4q2CxOZii8Na
 +AoohRW67R8v/pDVkBWfXvOt/dyfjaV+tUJ6GkXqp8LKZzVe6F9EDGC/RVHYS8zsKTr6yO8DfdS
 fVBPFij9oJNMbs/C+c0PqELcwp7HC6iuzmdNQIcUPO1EIli6B6wwlxAXMKUDnI8h6U3phXbkoYY
 9yErjQhcNFijaxnD8fXUck2b09ZFRNRU0botM06yOWBHDDlp1czCIBBIoUEirg0nxUm6mgJlMBV
 0FwYp+RA4+kEMXpPbw+SMLiuXMr0A5uZeXUtU9f0D+RWiQ7OvveULq/Tb7GkjAwVPx7GIvV+3r7
 iWcUK5yTxC2nefcKzx3QWu0en6qC+LRlfmvJ+XcJ/+GxtisjXootJHLdMYultLqLnwXDjxy01WX
 ICoq9+0UA2RYyYFeGePVOYD4PhyUsuc8kKKalz9uK0LgsaiOsElcprsRdv4SZIhcYEh+TEDilS+
 keFogxAFxHpoBJSDiOg==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b1305a1 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=RhhBY9JSujscMo38ao0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfXy8ld3VrgHbHD
 CQcIXE20/AXTSxH4HWxQ/TeYQaXQxJ1BEYAewWtzzZjWGr9PPngxiWnQSKjzPoDy04wRQZQSiMf
 aETe/DItC9oXrCK+VQrR3Hfu3ae27vw=
X-Proofpoint-ORIG-GUID: gvSkdjfHkDunXGZFwdGKJTjqLqRTQ6Is
X-Proofpoint-GUID: gvSkdjfHkDunXGZFwdGKJTjqLqRTQ6Is
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040073

The Gen1 firmware supports encoding VP8, but the iris driver never
advertised or wired up the codec.

Advertise VP8 through the Gen1 encode format list and register the VP8
profile control, sending the profile to the firmware through the
profile/level property. VP8 has no level, so only the profile is set.

The VP8 encoder also needs a SCRATCH_1 buffer, sized like the vendor
driver does: the H.264 formula with 16x16 macroblocks on a single pipe.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c      |  3 +++
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 23 ++++++++++++++++++++--
 .../platform/qcom/iris/iris_hfi_gen1_command.c     | 12 +++++++++++
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  5 +++++
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c |  4 ++++
 5 files changed, 45 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 5efbce4383c9..d6a5515e888f 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -642,6 +642,9 @@ int iris_set_profile_level_gen1(struct iris_inst *inst, enum platform_inst_fw_ca
 	if (inst->codec == V4L2_PIX_FMT_H264) {
 		pl.profile = inst->fw_caps[PROFILE_H264].value;
 		pl.level = inst->fw_caps[LEVEL_H264].value;
+	} else if (inst->codec == V4L2_PIX_FMT_VP8) {
+		pl.profile = inst->fw_caps[PROFILE_VP8].value;
+		pl.level = 0;
 	} else {
 		pl.profile = inst->fw_caps[PROFILE_HEVC].value;
 		pl.level = inst->fw_caps[LEVEL_HEVC].value;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index d3f579f43153..5e38f13e72a8 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -147,6 +147,19 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,
 	},
+	{
+		.cap_id = PROFILE_VP8,
+		.min = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
+		.max = V4L2_MPEG_VIDEO_VP8_PROFILE_3,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_0) |
+				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_1) |
+				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_2) |
+				BIT(V4L2_MPEG_VIDEO_VP8_PROFILE_3),
+		.value = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
+		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
+		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
+		.set = iris_set_profile_level_gen1,
+	},
 	{
 		.cap_id = HEADER_MODE,
 		.min = V4L2_MPEG_VIDEO_HEADER_MODE_SEPARATE,
@@ -470,6 +483,12 @@ static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
 static const u32 iris_hfi_gen1_enc_fmts[] = {
 	V4L2_PIX_FMT_H264,
 	V4L2_PIX_FMT_HEVC,
+	V4L2_PIX_FMT_VP8,
+};
+
+static const u32 iris_hfi_gen1_ar50lt_enc_fmts[] = {
+	V4L2_PIX_FMT_H264,
+	V4L2_PIX_FMT_HEVC,
 };
 
 const struct iris_firmware_data iris_hfi_gen1_data = {
@@ -891,8 +910,8 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
 
 	.dec_fmts = iris_hfi_gen1_ar50lt_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_dec_fmts),
-	.enc_fmts = iris_hfi_gen1_enc_fmts,
-	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_enc_fmts),
+	.enc_fmts = iris_hfi_gen1_ar50lt_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8250_vdec_input_config_param_default,
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index eebed65e95c7..862ce20e2c5d 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -543,6 +543,13 @@ static const struct iris_hfi_gen1_id_mapping iris_hfi_gen1_hevc_levels[] = {
 	{ HFI_HEVC_LEVEL_62, V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2 },
 };
 
+static const struct iris_hfi_gen1_id_mapping iris_hfi_gen1_vp8_profiles[] = {
+	{ HFI_VPX_PROFILE_VERSION_0, V4L2_MPEG_VIDEO_VP8_PROFILE_0 },
+	{ HFI_VPX_PROFILE_VERSION_1, V4L2_MPEG_VIDEO_VP8_PROFILE_1 },
+	{ HFI_VPX_PROFILE_VERSION_2, V4L2_MPEG_VIDEO_VP8_PROFILE_2 },
+	{ HFI_VPX_PROFILE_VERSION_3, V4L2_MPEG_VIDEO_VP8_PROFILE_3 },
+};
+
 static u32 iris_hfi_gen1_find_hfi_id(u32 v4l2_id,
 				     const struct iris_hfi_gen1_id_mapping *array,
 				     unsigned int array_sz)
@@ -578,6 +585,11 @@ iris_hfi_gen1_profile_level(struct iris_inst *inst, u32 v4l2_pf, u32 v4l2_lvl,
 		pl->level = iris_hfi_gen1_find_hfi_id(v4l2_lvl, iris_hfi_gen1_hevc_levels,
 						      ARRAY_SIZE(iris_hfi_gen1_hevc_levels));
 		break;
+	case V4L2_PIX_FMT_VP8:
+		pl->profile = iris_hfi_gen1_find_hfi_id(v4l2_pf, iris_hfi_gen1_vp8_profiles,
+							ARRAY_SIZE(iris_hfi_gen1_vp8_profiles));
+		pl->level = 0;
+		break;
 	default:
 		pl->profile = 0;
 		pl->level = 0;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index a834135954d9..d4a066d8765d 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -68,6 +68,11 @@
 #define HFI_VPX_LEVEL_VERSION_2				0x00000004
 #define HFI_VPX_LEVEL_VERSION_3				0x00000008
 
+#define HFI_VPX_PROFILE_VERSION_0			0x00000004
+#define HFI_VPX_PROFILE_VERSION_1			0x00000008
+#define HFI_VPX_PROFILE_VERSION_2			0x00000010
+#define HFI_VPX_PROFILE_VERSION_3			0x00000020
+
 #define HFI_MPEG2_PROFILE_SIMPLE			0x00000001
 #define HFI_MPEG2_PROFILE_MAIN				0x00000002
 
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index e74746d73ea7..47388036d1b6 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -2042,6 +2042,10 @@ static u32 iris_vpu_enc_scratch1_size(struct iris_inst *inst)
 	} else if (inst->codec == V4L2_PIX_FMT_HEVC) {
 		lcu_size = 32;
 		is_h265 = true;
+	} else if (inst->codec == V4L2_PIX_FMT_VP8) {
+		lcu_size = 16;
+		is_h265 = false;
+		num_vpp_pipes = 1;
 	} else {
 		return 0;
 	}

-- 
2.47.3

