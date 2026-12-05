Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512361;
	b=hFwQz2UYInlUJXzYwGYcli+88XTPBdfPo/9jXZdBaphlMwF+XSClc6IMK/dk1hse65+v
	 ISwIrO5d2+9AsOyoY95Apuk+8znDdCTel3l8+FnaL5s4AAygmbPtSY76arRH0/IJwwgfa
	 p6eLv4fT3l8dO1MQHk6NRff+6UhI7Nf5CfztGqaNLWDaPdpAw//crVQ13TxTZyz02SlKR
	 6sBEKRTx7VXQUHpGc4nuEXvFK1LI4ldIwCMrugYH4hoKh0rbwA4M8S53mj6zH39f4AmFe
	 lhM5GJP65B1l2RLu1bQIGmHAWwT+T4wmIxB8OfR3Rlf356FjFl3SRLNls1VlFF8MC1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eYx6eaPBkkndLfPiMsVp69IjrvWgUht0YZOyig/JkDg=;
	b=fFhq/GYWPak+pJUzJXGZB38Go/aw+GTLv34l+c5Km6Czx638YTqOw+33/Vh9gwpwNMV/
	 el7x+PbCZMoiPOEEwPz07i/XEHENhwC5r9Inz2aQ+fUHKNSDB8fe3yV1+PoxJHzeIGNwH
	 UCkyrvXDosxYfj1Y7UaxAXl0rEEsqaZFSxDXAEDG06c9c9k5pymhEuJn0dPlQOSqXe9wM
	 e/Vw6AB7Qcj+3z3Fx9ccRuhENXF85WRfkQQoVWosqBgu2Qcge9npDyRoL7NbigHKcGddZ
	 yk/8Z7X5jKzNun2UH+GILpMHpMo5GPKyKDobA0hoxAMQ3uFgHbbk40OweXz7fQHHSiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N44oxdXP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Da4Nh2Se;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFAA606A685
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 23:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFAA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N44oxdXP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Da4Nh2Se
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K68pI1784392
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 23:12:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eYx6eaPBkkndLfPiMsVp69IjrvWgUht0YZOyig/JkDg=; b=N44oxdXPdTUN9aJd
	VRvR3fmrSA2EAfWJyXqyg+ZToCd8LNBUJcM+Qf0sQ5vmIIIUTxAWYPCc9q6Krg5R
	riHq6Kc7gQkn+jDtjzYpVlA6tyf8V//1o1GvoPAFapISDCGbtfdicsn29sEUVmCJ
	Yygj9OQJ1c3FwWtfhA99tKUTChCCRDeP/dPdWZi8g4tEpdFtHrE65Tiv6oa4ynuQ
	PtlIPnWwV168fPSJb67vGej93csyvIILR449AuSVBknUUSMFeCfcNYYAXVRnOEFu
	UBgJLK5REdPIil9qvXXB/OfggSISUNsCqcNs+AAdoqjFMuykJ+9Miop8zNURkzEn
	fKPYcw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8aamj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 23:12:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9308eafb465so496691285a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 15:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796512359; x=1797117159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eYx6eaPBkkndLfPiMsVp69IjrvWgUht0YZOyig/JkDg=;
        b=Da4Nh2SePLOY4BVYnsKry5DlGkE5uU3+nYnypGb8xG6TE1Xlz2X+0A+3NEXLKQVWNC
         qZkYqSpDwDb98Wjib9z8Ijw41G13fEXPLVeoDNX2Q665y7Q/5N2nvkbHFpW+Nl/awhWK
         k93y94QY5ZtXasyvILJh0pErCEJ+S7rq5p/IsqPOsRfupcEyWD7DgAL92Xfl3ejDdAAU
         5N1tqhV/NlLDCVUA17yIsJPJXg69L41vNzHt55k3K1pfUBTUzj3wQ162efnMU6q56TrO
         XJtsdtXkzbaerHPKIc4cVZpORRwezu2DQ5YXJJpZyXr2if+0hO/p/7i7/rvADd9zcnKw
         TTiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512359; x=1797117159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYx6eaPBkkndLfPiMsVp69IjrvWgUht0YZOyig/JkDg=;
        b=laFrxUkbezOPbokgvqQpBVRygOfF8mDZ7hdQkRdYiRz563zPvgNRMyWyXoYhQmFvNj
         V5lj0glDlxfu/+Bc5pNJ+xgTLa2pHaNO4s3tw8djtIWgplMak8JJRjvRqhhDuseHo6HR
         UeZd8uzYYkLEqZUd0joE5UOg3Ncctt8qIwQ0ykBhCFEXFdYGb0/J6biy1puPmwen/5Rl
         KdTLF61pi5f+nTiL7cAZlmikyWWZeWm35YTZoBT8w4o6fK9DJ+RRk56tLREccdclDaNo
         4Ds6TZ8xpX1ly51vlPnMAEF8smgCPi3f9M6EWqPTR9e8QQTk9ih61a8GPvisN4O0j5PK
         VE+Q==
X-Forwarded-Encrypted: i=1; AL+hErF3h2xNW54S2CLnnTjplYO89Y4DLQBIGlGrhYl/aAeerFRUDoJF/Ewav9W/S1hcj7DKu2wHcS1ejmKmRscB@vger.kernel.org
X-Gm-Message-State: APuU4Z+l3PHjFb1FBqYD6kZl846w4P+xZPKV9Y/dIfD+Ca00BskrxZKK
	ieIeWB8PCjp0pZ0HpFj0VoELqF36zY51OOqLtImJTM7HEDSB4uDxVYcuUwWfPKoC7xY4seqzRIL
	NmMy4ukKyMQ739xNP+CNkG2V9aRahaz7oXBd6r5202tmgqRjptP/BmLT2NzmyuxUe/rEyziOEZl
	Mi
X-Gm-Gg: AZFdTZdEg0NTIqYaEyKpLp9Tj6mg7C8CZXna3J1A2AFaKC9vYqXo3yOFgL0pmKgpE9d
	IhjY8+OvlUrQg2vTR+kxZwn9npkiuWevR6SUtUKF7PpQ62FF/0nqNhPbzCSKY8m/m8Ot1LC3MKf
	SbgcBq8RBJr8kSPXj3fe4FUUAHMYe3YTAApGe+2WGYoZELtDWBU9BfYKMKBVl0KF46alv/BEsrq
	Xks3w1KVhtoap6Lw0SSt31fINJAuTn8EzImCxcQkMWUH66eD4AL6fcZ33PdxAIORhqlRi14IpeQ
	47kbSdvfGrKuZpmoOgxmC7uy2VkTa8n7d9IwklvW4/y9NUPhJ+G+8RJQ8MvoCkaQuJQZ+q4ELcR
	uwRo9qz7YhBg2gO8YcrkrLqDoa+q/oG1OqZatpNIeDvBMRbgwr48+R97Flzw0xd4/6u9U1rgW7K
	IrqfFTCJFLBSfdqmAuPUCj3gDr8wYVtSOBx4ZjRLGyDY55yi2w+jwQ4ySEfOGDeQ==
X-Received: by 2002:a05:620a:2945:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94a82dfabc0mr997121385a.54.1796512359391;
        Sat, 05 Dec 2026 15:12:39 -0800 (PST)
X-Received: by 2002:a05:620a:2945:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94a82dfabc0mr997118885a.54.1796512358963;
        Sat, 05 Dec 2026 15:12:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm528447e87.77.2026.12.05.15.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:37 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 01:09:51 +0200
Subject: [PATCH 5/5] media: iris: encode from P010 and QC10C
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
Message-Id: <20261206-b4-iris-gen1-10bit-v1-5-a01a8b901ce1@oss.qualcomm.com>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7631;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HKIs0UaJgck7PfLBRAR1cKKaatMilxW4zIBNOWmKraI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrFJpS9/0hkbqxEc7mwE7pyjWB/6ByaWtKe7BvJ
 n2Rtjp7r2CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxSaUgAKCRCLPIo+Aiko
 1T2AB/kBLVCHQ/keHYJcFh3hbZIVvPL4ugCDb+rAhaiYKBKKBgBNT47Hbqm0XpW107Z5SIicmMq
 qYTWoMC2+AOfzR52xIavx+np4qTKCvG47/+PTmavn/um08rNeBPkqWs0v9bEfmSp9617OaXDx9W
 LaIqGjpLAeBS0BUx4N4KM/O2IJp2p2avqFaSFvVoAdInj9HW/echGuUE1bQF0efpJcDT4yFbHeW
 xiz9u8BXtCtxAhJTPNJWcM5z3CxlVh3DKf39NhnSjzEqoLFRJoNT6b3KrwbSnU4ojZ+LkEZjlod
 jZyD4vVBw9ORBINIpayFbhB+LdMhE57qJF3eKOjmmK4kOXPy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfXzJSXyElAzqlW
 ZdOpO3RkJhVWb+XNSa0QkC5FfD/ETH8JQgXOClb+NQb7H/UYvNwjR+k0yNUOHRQR5XAsohAvdRB
 NSwnguIxCn19smuL80R0wdvBPwgJqow=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX5CucUaNyVRkS
 MZ3PVthtjU+wca+YOUpEzThwEFP0p5qvyJTzrOGSZGmavMql2DDO02uypyh+0OhzDIuKcexE+Ai
 5c1A/F5X70J+78t3aG8s30M3oIy3z2c++LHmTXku0Nzb4HOF7zSycg9oXRjoxsHmtlSODX+eV8w
 mRin8aIXj+sndI6/dJpOe01gQitBeimyEfUXdkB+CT3M3ZTaSnhxv4hwnybHlyhHZwPjOejwNUZ
 mfwxS7XklEIPw/F/7YIioFUEbyz0XMCk+D2B2GIf+ouVb2Z4LpoqTHKOLKQ7hwMudT9VwqVdSl5
 wMZc9FlZg0xRnN6zRi+kJWjT6wmPlGMIknmubQ/PbA+den71RQXHwrZEdC1dRLY5WPEWZgIrVpa
 CpOetN1eXQtV5GxFNuTmrnv1ZgTyf2LAjLzaYiwjKiAhMRRtm015YZmDxiNmahHkSAX6DZEaj3r
 VPN84H8dWBEHg2tI9Zg==
X-Proofpoint-GUID: OLX8btpdQGTOFmNqjnPnqzUrbsTnosbn
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b149a68 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=3IwqkmSbR4uC4UKh19cA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: OLX8btpdQGTOFmNqjnPnqzUrbsTnosbn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050092

The firmware on both HFI generations takes P010 and compressed P030
(TP10, V4L2 QC10C) frames as encoder input and encodes them as
HEVC Main 10, but the driver only offers 8-bit input formats, so 10-bit
content has to be truncated to 8 bits before it can be encoded.

Offer P010 and QC10C as encoder input while the codec is HEVC, laid out
as the decoder lays them out, and switch the input back to NV12 when
another codec is chosen. On gen1 leave out the NV12-style plane stride
for QC10C, as the downstream driver does for UBWC input: the firmware
works the P030 layout out from the resolution.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c     |  4 +
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  4 +
 drivers/media/platform/qcom/iris/iris_venc.c       | 89 +++++++++++++++++-----
 3 files changed, 78 insertions(+), 19 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index da8f3bd37f76..2d1daaf2a100 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -488,6 +488,10 @@ int iris_get_buffer_size(struct iris_inst *inst,
 		case BUF_INPUT:
 			if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_QC08C)
 				return iris_yuv_buffer_size_qc08c(inst);
+			else if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_QC10C)
+				return iris_yuv_buffer_size_qc10c(inst);
+			else if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_P010)
+				return iris_yuv_buffer_size_p010(inst);
 			else
 				return iris_yuv_buffer_size_nv12(inst);
 		case BUF_OUTPUT:
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 2448fc453061..ecca4bc28332 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -1178,6 +1178,10 @@ static int iris_hfi_gen1_set_stride(struct iris_inst *inst, u32 plane)
 	const u32 ptype = HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_INFO;
 	struct hfi_uncompressed_plane_actual_info plane_actual_info;
 
+	/* the firmware derives the compressed P030 layout from the resolution */
+	if (inst->fmt_src->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_QC10C)
+		return 0;
+
 	plane_actual_info.buffer_type = HFI_BUFFER_INPUT;
 	plane_actual_info.num_planes = 2;
 	plane_actual_info.plane_format[0].actual_stride =
diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
index 91e70da4d7b6..d324f0528895 100644
--- a/drivers/media/platform/qcom/iris/iris_venc.c
+++ b/drivers/media/platform/qcom/iris/iris_venc.c
@@ -86,26 +86,56 @@ static const u32 iris_venc_formats_out[] = {
 	V4L2_PIX_FMT_QC08C,
 };
 
+static const u32 iris_venc_formats_hevc_out[] = {
+	V4L2_PIX_FMT_NV12,
+	V4L2_PIX_FMT_NV21,
+	V4L2_PIX_FMT_QC08C,
+	V4L2_PIX_FMT_P010,
+	V4L2_PIX_FMT_QC10C,
+};
+
 static const u32 iris_venc_formats_noubwc_out[] = {
 	V4L2_PIX_FMT_NV12,
 	V4L2_PIX_FMT_NV21,
 };
 
+static const u32 iris_venc_formats_noubwc_hevc_out[] = {
+	V4L2_PIX_FMT_NV12,
+	V4L2_PIX_FMT_NV21,
+	V4L2_PIX_FMT_P010,
+};
+
+static const u32 *iris_venc_raw_formats(struct iris_inst *inst, unsigned int *size)
+{
+	bool ubwc = inst->core->ubwc_cfg->ubwc_enc_version;
+
+	if (inst->codec == V4L2_PIX_FMT_HEVC) {
+		if (ubwc) {
+			*size = ARRAY_SIZE(iris_venc_formats_hevc_out);
+			return iris_venc_formats_hevc_out;
+		}
+
+		*size = ARRAY_SIZE(iris_venc_formats_noubwc_hevc_out);
+		return iris_venc_formats_noubwc_hevc_out;
+	}
+
+	if (ubwc) {
+		*size = ARRAY_SIZE(iris_venc_formats_out);
+		return iris_venc_formats_out;
+	}
+
+	*size = ARRAY_SIZE(iris_venc_formats_noubwc_out);
+	return iris_venc_formats_noubwc_out;
+}
+
 static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
 {
-	const struct qcom_ubwc_cfg_data *ubwc = inst->core->ubwc_cfg;
 	unsigned int size, i;
 	const u32 *fmt;
 
 	switch (type) {
 	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
-		if (ubwc->ubwc_enc_version) {
-			fmt = iris_venc_formats_out;
-			size = ARRAY_SIZE(iris_venc_formats_out);
-		} else {
-			fmt = iris_venc_formats_noubwc_out;
-			size = ARRAY_SIZE(iris_venc_formats_noubwc_out);
-		}
+		fmt = iris_venc_raw_formats(inst, &size);
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
 		fmt = inst->core->iris_firmware_data->enc_fmts;
@@ -125,19 +155,12 @@ static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
 
 static u32 find_format_by_index(struct iris_inst *inst, u32 index, u32 type)
 {
-	const struct qcom_ubwc_cfg_data *ubwc = inst->core->ubwc_cfg;
 	unsigned int size;
 	const u32 *fmt;
 
 	switch (type) {
 	case V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE:
-		if (ubwc->ubwc_enc_version) {
-			fmt = iris_venc_formats_out;
-			size = ARRAY_SIZE(iris_venc_formats_out);
-		} else {
-			fmt = iris_venc_formats_noubwc_out;
-			size = ARRAY_SIZE(iris_venc_formats_noubwc_out);
-		}
+		fmt = iris_venc_raw_formats(inst, &size);
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
 		fmt = inst->core->iris_firmware_data->enc_fmts;
@@ -217,6 +240,8 @@ int iris_venc_try_fmt(struct iris_inst *inst, struct v4l2_format *f)
 	return 0;
 }
 
+static int iris_venc_s_fmt_input(struct iris_inst *inst, struct v4l2_format *f);
+
 static int iris_venc_s_fmt_output(struct iris_inst *inst, struct v4l2_format *f)
 {
 	struct v4l2_format *fmt;
@@ -263,6 +288,17 @@ static int iris_venc_s_fmt_output(struct iris_inst *inst, struct v4l2_format *f)
 	inst->codec = f->fmt.pix_mp.pixelformat;
 	memcpy(f, fmt, sizeof(struct v4l2_format));
 
+	if (!check_format(inst, inst->fmt_src->fmt.pix_mp.pixelformat,
+			  V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)) {
+		struct v4l2_format input = *inst->fmt_src;
+
+		input.fmt.pix_mp.pixelformat = V4L2_PIX_FMT_NV12;
+		input.fmt.pix_mp.width = inst->enc_raw_width;
+		input.fmt.pix_mp.height = inst->enc_raw_height;
+
+		return iris_venc_s_fmt_input(inst, &input);
+	}
+
 	return 0;
 }
 
@@ -277,11 +313,26 @@ static int iris_venc_s_fmt_input(struct iris_inst *inst, struct v4l2_format *f)
 
 	fmt = inst->fmt_src;
 	fmt->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
-	fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, 128);
-	fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 32);
 	fmt->fmt.pix_mp.num_planes = 1;
 	fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
-	fmt->fmt.pix_mp.plane_fmt[0].bytesperline = ALIGN(f->fmt.pix_mp.width, 128);
+	switch (f->fmt.pix_mp.pixelformat) {
+	case V4L2_PIX_FMT_P010:
+		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, 128);
+		fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 32);
+		fmt->fmt.pix_mp.plane_fmt[0].bytesperline = ALIGN(f->fmt.pix_mp.width * 2, 256);
+		break;
+	case V4L2_PIX_FMT_QC10C:
+		fmt->fmt.pix_mp.width = roundup(f->fmt.pix_mp.width, 192);
+		fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 16);
+		fmt->fmt.pix_mp.plane_fmt[0].bytesperline =
+			ALIGN(fmt->fmt.pix_mp.width * 4 / 3, 256);
+		break;
+	default:
+		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, 128);
+		fmt->fmt.pix_mp.height = ALIGN(f->fmt.pix_mp.height, 32);
+		fmt->fmt.pix_mp.plane_fmt[0].bytesperline = ALIGN(f->fmt.pix_mp.width, 128);
+		break;
+	}
 	fmt->fmt.pix_mp.plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_INPUT);
 
 	fmt->fmt.pix_mp.colorspace = f->fmt.pix_mp.colorspace;

-- 
2.47.3

