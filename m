Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533317;
	b=enak5nC7jWngsHy/ynNVhe8U3cz0D6geUsFczwMshkOjSODXM/JZttpji3Wy/ZYRX8bR
	 BOF8ZRTtg1Sh1UkL/9SlxZS8pHsTKkvAORzMEklQBYgOhFLM27cCDDGE0+4spQ7iBflci
	 V0cw9fQXNT/0EKlaFy98b0XsZTJdRC9+RyvgqkjPgFADvFmOM/8c9TlaDOPskf+SCE1mv
	 qRG+9YHUj8pP1OLsStlRVC4wwmsypTFtO5GeBVBd79gKt5ZC6w5mEGBSHheByhTBE9XLM
	 e/sOgW16ZjWfU5bPITV46QGAm6U8HftLkfzyxIq8B8uWkKcE6rfUEc/K3lnkEwpCb3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K0d1R1NqcUP/Y/68CfKf6yMnAjm7zWavqrQiGnRO4tY=;
	b=jtdZKmMjlcLUKpmhm3Q7n6YPt/2TSKwVFNdXsNwVQSCLri3pcsWqjoRaNmYsJWETEWdd
	 VUCSKBi3ChAknPNECJLvigR/NgINCR6uZNsvWy1RlVqk9xvKQgEugzCK8SBNJjvT+/Uvx
	 ZWEdTnH0Nnrchv69zsEntZh5NcYdvvIyPLfKmp0vFbqyze5oOXWew51q7WoQHmokJFOjE
	 gB8f+z3JpKYRSpg9fK1s4uLYQo30aT/0tYJRqnxixeln+02monK4TMfqUkqu9lfiWqjZB
	 tQKsNtGi1xhicVhX4UfaXkogmmuT4nW4OW3gYGtH8Hrh4s/6PQOk82+G12q2FVoSf2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aKZC2Az/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QLW2EeJN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF82606A332
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF82606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aKZC2Az/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QLW2EeJN
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8UaN891127
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=K0d1R1NqcUP
	/Y/68CfKf6yMnAjm7zWavqrQiGnRO4tY=; b=aKZC2Az/4PgjZdaxwSe0VcUTlB8
	cNbsMsuoxqXSSQlkBRMJpNKibiHf/hu+TyH/LXb4HpRX0SbO1OE6XFR/aYxlOAuL
	Ce10DHJPjojqi0ifp2oJd30H4rAFFfjx1o2Ri+Gb1bxyZjsMsblWa/kmjvH9yZ4/
	4K0AmOEn3+u2qRZ/GCc+BocZo22yvayOBIkmGLgnUQ2op486qZvV6VCqYhPfhIGU
	QnWCzuurbOsJl+YEI0YrQuekxKV2CZrUR3eeYJSqaqj+04/xNfqy95HyzMfrKe5P
	qB0pDuY60S0gHZvFFfc+hNiD/5cI5U/2GfdUUtKsEq/x5z4UOPdq9tnKvlA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s20kx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:48:36 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20fbb4420so12519515ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533315; x=1798138115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0d1R1NqcUP/Y/68CfKf6yMnAjm7zWavqrQiGnRO4tY=;
        b=QLW2EeJNK5iCslvkLbBhDlCIA5kmLM+IbJYOYb1rU8TmJ3FlMF/u/c/4Y+w+IqscU2
         HVn+1977rB2thDMFam0Vhi4oUfvsyyFlZzSp9gCS/houcAjG3aBrWXXhQknAPoFPPFsx
         pJZAzATepjz2xh4ZCRbkNdgck2SWZph2iD9cpaDws+wnS1F3fc1mkv/zbqTer6UdAHLs
         p3nB43AK/UmlZf4wzpLP3VSZcltMKRDWmL4894RRzZzERxeYxu0EoM6Z74+LV/qUY40M
         Vkxkx0T3LvIgFz/DAf2fBMq7s0NgPeHWKL43SA05uO6LDcahNq8+n3lwvXfz8aLq97mB
         ueuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533315; x=1798138115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K0d1R1NqcUP/Y/68CfKf6yMnAjm7zWavqrQiGnRO4tY=;
        b=l5PybVO6anLa1mjhaxQhOJ5M3VLEX77G0venqir5VYuFn7/1DVS9RlJNGk9CfYISDm
         DjqAo2QDTYSMmYVjEBcHXNc9ZTNaGsI3YzlnVs83eG62SEKkiS3gGJnoLyrJZXLICaWk
         +xyZgZJVvltJHDjipJveNXMvH9zWXATrlCiqEMqql3UCvXTJWrn5ge1BHHEwX41xVAYo
         MsM8BCYDCQe/UEh5EZ7t8S+AcgmWnthuG9CbY8NjME/Y26NQ5fjLmvByExTN50ZX4RSF
         sjUk/aKNCIBAzqQsyDaKQJWIfzRsIgHnPLftICanjscqkwZsLNgaJM4GhrHVMNFykwyf
         U3dQ==
X-Forwarded-Encrypted: i=1; AL+hErFh8/Kv8TY5ImSdbtTcJWciOqbWnLKM0DgbLqoAZ8HxmbO4DAI9p+IviZz0XdZwuuHFc4afTGal+NeRwD3H@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ++KIfL5WFUZbsqaJcwtDkOLj9OHx/DEi6K+FTnuhar8ach+R
	tst+7nJLmoNHDrRsrBYVsFNLKQGiWP4S1EjU4eMPFz+QEKk4/uyEPziReKQlN/+xg1EHVaGJquA
	jDZB521lrSQiH30hZMJXPGNdSNVwLe87tCkdI/obHeGesL049UUtmci63K2m9cHqwMipj
X-Gm-Gg: AZFdTZcULhyQfczNaIyxjhPt6IKq+ksGUqIbQCEiMTGmDRFQUHqZVEl8lGsORU0WTse
	MNqAmPCfxyHb7OM3mwBA2twrXtwOeeo0MZSJiPgvyPZRQ3wyNyDwZxpRIt2/HLXholzqZzpMjSk
	TGSp3Q83WPmJFuRyw9J0PUrGv+wos/qSKuJhkTQCb3EjkPFVJOjWaDaD+tIpKhswkXaBv06e281
	XImOahU8jAMtkXaRZd4P0NbABw2aUbu5GBgn7eglJ6WWpguhWGxa+1dEnhjDzjzY98qqsxm5LD3
	VYfq9ZcWLtv9Ttqxisv98+wrDBtMZEuocjAMJz5v1ftmw3sXkEuSd0GZDKcQSMD6pDJ+mTwF7Jy
	bqnX3o0W8Z2i1cD43R9bt2zQm+SmbH26XGUiOxH+2jRSHp25nrw9IQcvB8fIYk2y/BfC61c8Q0B
	fFETYQEQ5QJotA
X-Received: by 2002:a17:903:458c:b0:2f5:342:c615 with SMTP id d9443c01a7336-2f53b4d0c8bmr33770445ad.40.1797533315232;
        Thu, 17 Dec 2026 10:48:35 -0800 (PST)
X-Received: by 2002:a17:903:458c:b0:2f5:342:c615 with SMTP id d9443c01a7336-2f53b4d0c8bmr33770245ad.40.1797533314704;
        Thu, 17 Dec 2026 10:48:34 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:48:33 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 15/36] media: qcom: av1e: Use the firmware frame size limits
Date: Fri, 18 Dec 2026 00:16:03 +0530
Message-ID: <20261217184700.2460913-16-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: bxZIHqk1z9gb_-egy9htLtotc5n4gbt_
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b242e84 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=v-018rHKV16pNiGIluAA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: bxZIHqk1z9gb_-egy9htLtotc5n4gbt_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX/94CeJWfIw3A
 mELwj2YOfvEpvQNiHOikmSZEl4auTRD8sFJveAbev1eSW2Brbis+tbdJKGvcOHKLoJyQZr+qUMH
 OOH3F+3jsYbWgRR5TeWhBaF+Ysq7eHhNpWCU/DFH0sNEihj6TZgbirOTc5cZ6FxBWX5+Kwap2FI
 yLU6ue6o82+bsDMkxe0L8NRi4iBJMcjZW3i5zCNdbhCAdswAzgba7ehMei5FE4EzrycIF4JuHvK
 Z16DknLhTEIYZfwgqXY2PkcLWDf99MAsbsHXJPBKzvC4zddy12z+qTsbWcFdbXAhvf1S6kqVg9L
 4QP5YmOhilfvUjVcMKTgugSrDaJXHCgRyUCzdiEB5GEU14E4Rr23vOfv0vhfNukvRwkJleghT2z
 ChLETe49bFXkzCbi77fXEl0aaL2/dOMpA9BvKkeD3TUJ4FemS3GhOI+5+DMu4369EF83QDHYC6K
 5fqXvWHrn2c7py4V4ZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX/m3YB4LykS2a
 HMfnFQDKh4t6HpdVnDA7v6R+tTfa/UzDd2Rm6Mn6biKpt+O02zJDPaQng39TCO+UCJIEA6LzbFt
 5JYhYO+bHAAsqCw7NAaIHrOYd0rbycg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

The codec caps report the smallest and largest frame the firmware
encodes. Take them from HFI_PROP_CODEC_CAPS and use them to clamp the
OUTPUT format and in VIDIOC_ENUM_FRAMESIZES. The firmware range narrows
the driver range of 128 to 8192, rounded to even, and the driver range
is kept when the firmware reports none or an empty one. The default
format set at open is clamped as well.

The caps the driver has no use for are only logged.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.h  |  4 ++
 .../platform/qcom/av1e/av1e_hfi_packet.c      | 14 ++++++
 drivers/media/platform/qcom/av1e/av1e_vidc.c  | 46 ++++++++++++++++---
 3 files changed, 57 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 77d7f45ef1cd..48eccf8f2abb 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -98,6 +98,10 @@ struct av1e_intf_ver {
  */
 struct av1e_codec_caps {
 	u32 codec;
+	u32 min_width;
+	u32 max_width;
+	u32 min_height;
+	u32 max_height;
 };
 
 /* struct av1e_vpu_info - VPU identification read at boot, kept for logging */
diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
index d38c55fbe7c2..e7013f821038 100644
--- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
+++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
@@ -177,5 +177,19 @@ int av1e_hfi_process_prop_caps_resp(struct av1e_core *core, struct av1e_hfi_pkt
 	}
 	caps->codec = payload[0];
 
+	caps->max_width = (payload[2] & 0xffff0000) >> 16;
+	caps->min_width = payload[2] & 0x0000ffff;
+	caps->max_height = (payload[3] & 0xffff0000) >> 16;
+	caps->min_height = payload[3] & 0x0000ffff;
+	dev_dbg(core->dev, "caps: fw width %u..%u height %u..%u\n",
+		caps->min_width, caps->max_width, caps->min_height, caps->max_height);
+
+	/* Not used by the driver, logged as reported (FW units, 64x64 blocks) */
+	dev_dbg(core->dev, "caps: color formats 0x%x mbs/frame %u mbs/sec %u secure %u\n",
+		payload[1], payload[4], payload[5], payload[6]);
+	dev_dbg(core->dev, "caps: bframes %u layers %u ltr %u ctb 0x%x profile 0x%x\n",
+		payload[10] & 0x07, payload[11], payload[12], payload[13],
+		(payload[14] & 0xffff0000) >> 16);
+
 	return 0;
 }
diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media/platform/qcom/av1e/av1e_vidc.c
index 62c11391b6b2..27da10748afc 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
@@ -65,6 +65,29 @@ static struct av1e_inst *av1e_file_to_inst(struct file *filp)
 	return av1e_fh_to_inst(file_to_v4l2_fh(filp));
 }
 
+/*
+ * The firmware range narrows the driver one, a zero max means no limit. Both
+ * ends are even for NV12, an empty range falls back to the driver defaults.
+ */
+static void av1e_dim_range(u32 fw_min, u32 fw_max, u32 *min, u32 *max)
+{
+	*min = ALIGN(max_t(u32, fw_min, AV1E_DEF_MIN_DIM), 2);
+	*max = ALIGN_DOWN(min_t(u32, fw_max ?: AV1E_DEF_MAX_DIM, AV1E_DEF_MAX_DIM), 2);
+	if (*min > *max) {
+		*min = AV1E_DEF_MIN_DIM;
+		*max = AV1E_DEF_MAX_DIM;
+	}
+}
+
+static void av1e_dim_limits(struct av1e_core *core, u32 *min_w, u32 *max_w, u32 *min_h,
+			    u32 *max_h)
+{
+	const struct av1e_codec_caps *caps = &core->caps;
+
+	av1e_dim_range(caps->min_width, caps->max_width, min_w, max_w);
+	av1e_dim_range(caps->min_height, caps->max_height, min_h, max_h);
+}
+
 /*
  * Compute the OUTPUT layout for @width x @height with the firmware buffer
  * requirements and the matching CAPTURE size.
@@ -174,11 +197,13 @@ static int av1e_try_fmt_out(struct av1e_inst *inst, struct v4l2_format *f, u32 *
 			    u32 *height)
 {
 	struct v4l2_pix_format_mplane *pix = &f->fmt.pix_mp;
+	u32 min_w, max_w, min_h, max_h;
 	int ret;
 
+	av1e_dim_limits(inst->core, &min_w, &max_w, &min_h, &max_h);
 	/* Clamp first, ALIGN() of a huge size wraps */
-	*width = ALIGN(clamp(pix->width, AV1E_DEF_MIN_DIM, AV1E_DEF_MAX_DIM), 2);
-	*height = ALIGN(clamp(pix->height, AV1E_DEF_MIN_DIM, AV1E_DEF_MAX_DIM), 2);
+	*width = ALIGN(clamp(pix->width, min_w, max_w), 2);
+	*height = ALIGN(clamp(pix->height, min_h, max_h), 2);
 
 	ret = av1e_calc_fmt(inst, *width, *height, pix, NULL);
 	if (ret)
@@ -265,18 +290,22 @@ static int av1e_s_fmt_vid_cap(struct file *filp, void *fh, struct v4l2_format *f
 
 static int av1e_enum_framesizes(struct file *filp, void *fh, struct v4l2_frmsizeenum *fsize)
 {
+	struct av1e_inst *inst = av1e_file_to_inst(filp);
+	u32 min_w, max_w, min_h, max_h;
+
 	if (fsize->index)
 		return -EINVAL;
 
 	if (fsize->pixel_format != V4L2_PIX_FMT_NV12 && fsize->pixel_format != V4L2_PIX_FMT_AV1)
 		return -EINVAL;
 
+	av1e_dim_limits(inst->core, &min_w, &max_w, &min_h, &max_h);
 	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
-	fsize->stepwise.min_width = AV1E_DEF_MIN_DIM;
-	fsize->stepwise.max_width = AV1E_DEF_MAX_DIM;
+	fsize->stepwise.min_width = min_w;
+	fsize->stepwise.max_width = max_w;
 	fsize->stepwise.step_width = 2;
-	fsize->stepwise.min_height = AV1E_DEF_MIN_DIM;
-	fsize->stepwise.max_height = AV1E_DEF_MAX_DIM;
+	fsize->stepwise.min_height = min_h;
+	fsize->stepwise.max_height = max_h;
 	fsize->stepwise.step_height = 2;
 
 	return 0;
@@ -285,6 +314,7 @@ static int av1e_enum_framesizes(struct file *filp, void *fh, struct v4l2_frmsize
 static int av1e_open(struct file *filp)
 {
 	struct av1e_core *core = video_drvdata(filp);
+	u32 min_w, max_w, min_h, max_h;
 	struct av1e_inst *inst;
 	int ret;
 
@@ -303,7 +333,9 @@ static int av1e_open(struct file *filp)
 
 	v4l2_fh_init(&inst->fh, video_devdata(filp));
 
-	ret = av1e_set_src_fmt(inst, AV1E_DEF_WIDTH, AV1E_DEF_HEIGHT);
+	av1e_dim_limits(core, &min_w, &max_w, &min_h, &max_h);
+	ret = av1e_set_src_fmt(inst, clamp(AV1E_DEF_WIDTH, min_w, max_w),
+			       clamp(AV1E_DEF_HEIGHT, min_h, max_h));
 	if (ret)
 		goto err_fh_exit;
 
-- 
2.43.0

