Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126878;
	b=ovmvKgideRRZ/8BgoPblH/C5dkMp5bDZLUB8R3YOPK/QrawNRk9YSURQxTqKmAq29ToK
	 nNCdbmdkpkvgywTuAxAmGMUlHIUckZvAcqFGywVITmZn0TiPGnC2k6oE90prBV1DHOkpM
	 TPrRNkOGL7G3lPXldQ9IQdXsCw1ScGwnvMgIw70JKjBOG+aReFPTCQMcPdY8UcJSlxIYy
	 y6su4eUFRQWKI6g7/2v/hgCfQsRO5Mqoe9eio152257lD1FHng+/pbkTrPJFJ5iiWF7zR
	 WzFMDWw67t+Kb0TFUSZW5Ic05TODL/4Y8BZflrnDTieNyT8XaMFfJ8hRCCEfZ1fTuFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1ySXiwIj8MgnBMkJTgF/q0kHmp18EH1C9SuoKEdS9e8=;
	b=TgrvlvlgwWg35Sa/eByZNVdjLEo5Zw8y5mCnxvC/BNzOYkFoIZlSVeniQSd7luylRqns
	 jxZbQkBSDxYxvsv2DaIUZv8xm6ENbVeeBDrLaFLNTWRBvpBpQcVk+lruUYt7mUT25zB0V
	 fY8CNEZewcuA+vWz+8cLh8UTgxmltZWz13dAWXrODK6OAinPL42fiuv/duC5MehPlz11O
	 YIsGXih5EX8BxqCevIMA33/3Qje7IpRyBMqZIhbecwVgDTbPUdr487A/4uR/+CiRxA9Yr
	 v3NxGaofY7JGBHpeN1UmYb26K22/RyVtcK1ALjDZXoCSBV4iu3mZiXXlmRfXFqDhmrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Os1xodYq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GcCVopXK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30944606A31D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30944606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Os1xodYq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GcCVopXK
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaLPP826106
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1ySXiwIj8MgnBMkJTgF/q0kHmp18EH1C9SuoKEdS9e8=; b=Os1xodYqF0MHc53m
	2LQEgfjSk6m2JsggvHCNH8f7O+Nn4kgl3iOGY8wEzzm3NZLTzIRqfgWcKBNVsU33
	aNzbqI406GtXMHDtTpskNtazwmQGinuodHoMOSXm2JL6s5opTvQkLMHMO8PjDvU5
	XAOBt/4Z7vXqwAjTf9W4r21nClbOqkqkhUjiSLfafS8R29GfcDMN30mwku/4ZeJJ
	Hefdpv78CV7Le4CGMVupjh+MqkuomwxZlLU1TCoE48e0eLHVMRGYy2yKbUKNsFlJ
	FOvFOb+AtvUmJ/t/3IlbJVD3k2dyN8Sxk1bHa3oWJLrSc3hGXWjOhYoGdXyf+Pzs
	pJSHfQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh9v26-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:54:37 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so747843385a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126876; x=1797731676; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ySXiwIj8MgnBMkJTgF/q0kHmp18EH1C9SuoKEdS9e8=;
        b=GcCVopXKD1pzxsmTax7mht/CoEj46PXeaNuVItZzwjGztJvQETOHBVUWfZf2JSfGR6
         9aqIK/Y1jHUk87pYIUcr9otI6CVM2D5nEk5lZ/ONhu6yYqv/Qff8Q2h9JaP82UnVQa7Z
         7Qw/mdM7FW9HIvvS06AVKcT32p+MLDEK9S7O+3KgHer+Xu4njffhWsGSOTToKjl9Qt7M
         yZiO3y9HNDHU6XN9kRfWX7TrzT2d3nmdfKZ0AANcQ6ens13PvIW8jjcpsxSgJ7lRrJzX
         R7xvviRO943AawvzE0BgWyCbn18YKqfEuVxe203EOWQGrSB8EW4REZ2miAywsQhen5ya
         wstw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126876; x=1797731676;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ySXiwIj8MgnBMkJTgF/q0kHmp18EH1C9SuoKEdS9e8=;
        b=qkGMw0+QYrA3yjlccCRX2rP4z2JeJv/o/chAIduoZCpEGm4MAUx8+hCE/iuHtHKIln
         K8ZjpzaX6TJRUTSbAHiVy6eeMexmuSBvcODepqhA4grp37PxB9kWd7ZM8sv0NeOQ+HLI
         nFJTOw2r3r6GFnXP5PQt/uPWL5OkG9IvyxUf+047c4SoAGmzrofetVoEYy6EeaW8/m92
         v0vn+Ggb3M80K5tZxGLpjWxiEwjfm5EyVsMYbK94NssuHsWDxxANV2f7K0MoNcjt5mgp
         mndUoS5tuijbgHP1bu8A0DdlGpRUWX7EuPk6FHGyBsr8vQ9kKObHd0/ietuLZLqLRh5x
         8GXw==
X-Forwarded-Encrypted: i=1; AL+hErH2O569lN6pjMyjGjHjTT8EQpAWWCJiM6IgVDSj16Wq0fACcYsEbggHnnXuMhUkQu4md4/vrN5IFYoOFeGV@vger.kernel.org
X-Gm-Message-State: APuU4Z+LSHh8fcnz9NI7QxMh/+hSHHDoO1SunhSbO9a9ki2SFC5LzS8V
	0GGloIqjOiXZft1j9HL/5NrZMR59/7sgFPXbl6MzNgq8zpntaWmKyfjYq+jTlZQ2jiB34x1yrmj
	ZdhPlVdNIcQSw2PA9ycSuIc9/DKRZRhSP+Qnq/TKPlDPC7+3K8dyqCkFwzoMQCJA5+QDm
X-Gm-Gg: AZFdTZcVK4Rgu/ixDgMe2J1fMZsJoy/qLH9uRe34FwRgJqEsJyp6JhRO3sehyAyjpTB
	Rf7sraf8u3RZlaJ+7Hdb4Ju9mrbUDc80qTbuwyB29zYc3DOt4OyMbR9m7MTOzkackVctSNEPGS5
	TUsa5YpFLW8t5DjuTx1sv5W/TXz70wximOMuJ0OnW6Z5zGQyQ94n0N192v8dzm6x12ql7iMqkCY
	QKpDCpKc+Ge0uUO5ks08xJnYnyQPAOU6f7vKMHZDm4qZGtcV+4eT5APChSgVU6E1gc0/BrwPG6f
	2NgvOithyrYMj9j0MLg/wLF4tbUeOAeP4lpTv1osfrW4+c9K7Ylw6NIBkNugM+n4NuHNOd+yMcO
	vCCVU+VfhSWMt2WNsxopC6Qc5YaCRulEv1FmH9HtlwzersIiXyWqL1Ud/8uwYgnlBZFdPViU/+P
	GW70vTlmfQhw+UyNCPWOzZTPvl/3msobP1aBtoaE1+o9ljclxRktkCnuUegrAQlA==
X-Received: by 2002:a05:620a:371b:b0:949:710e:2ccc with SMTP id af79cd13be357-94b003c2caemr431035885a.77.1797126876455;
        Sat, 12 Dec 2026 17:54:36 -0800 (PST)
X-Received: by 2002:a05:620a:371b:b0:949:710e:2ccc with SMTP id af79cd13be357-94b003c2caemr431033685a.77.1797126875980;
        Sat, 12 Dec 2026 17:54:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:01 +0200
Subject: [PATCH v3 08/15] media: iris: add VP8 decode support on Gen1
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
Message-Id: <20261213-iris-vp8-v3-8-5ad9bb1e08a8@oss.qualcomm.com>
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=12721;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4cM626KZoLiUiaqWQPnOAtYu66ot1aGZ7XYoTdMBEsM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq4ebpMJvERnvYODQ1pvOvokyqb7tqKRwr1r
 mubl+zUKUOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36uAAKCRCLPIo+Aiko
 1cAtB/9ZFkAcN6N8Ptqst0+gkXtLsR3FkVyDVyQ8tV6yDr/VaupTbHlu2WUDiKvI9zGfIt5Xgnj
 rQtIyvACxwR6OELA5spmmDXqDLax+6O77bB4Tn2/6GFodGlm4SRObtLxD02UuxKaUNSIixuQyEh
 Z2C22m1g0vT9U3/rjPDYytqvJ5Zn2vEE7wujQ4LV/d0JZdoSYSEyBiDhZFtupdLVL/jFEFuIU5A
 HBSMbzHi/mLstQSxhH9VRPgBZW0Vc4p2yzAEv8lWeyuW0r14y9kv0CQSbFi9nYebji8BEOqsZPi
 omcy3ftaIERpAsHqLMLEj/ItTo6kMzINOzfTSr99hODtVvjx
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXy4NwtlYe0hqc
 Wg1IfvfhGrJIkdnIkyq6sKZMj8eNylEqfRdqRjQQL5rHDDsAgYcsWYZVrUEFXT3D6HKrSv0uAKu
 PrkPsKsFAHczuBPUDCkFWWPq+9RIK8OKyDGD4uRksfSrMxjW8y58qNPo0cUteIl9Gt3UezkUmpT
 lRpuqJk/nMlHSeCJjlOQkTa+nXBsEFsCQ5nBFDtZ0RfDJ0JHHAv9QAHeZcC6r39Dh5Vhh6HKzsi
 6KzwtdePMCpNEyCWMYbwG09PSNs76gEOCPyKN3L4Jar4+0c7jQ9hN+qwicLfvHbo1ChMXromcny
 nT6ubVUH86xPc7yD+S+xwAKwDbhDHQ5Azej6Jri/yf07U7amUXDezZuRtydvI3eNA3uK7xSZF9I
 Gj3ZH8Sob4+uSHmC3RYDljqKKy8juKhj5PfC3Vz7YUC9kxX+2RDHKUpY83gM4IwSMysWQf248DR
 pFLZ1eENXAFkX7eMG8g==
X-Proofpoint-GUID: 3yqJCb0zGRayNHoY0vZiiTp0TbRBoDkW
X-Proofpoint-ORIG-GUID: 3yqJCb0zGRayNHoY0vZiiTp0TbRBoDkW
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1dfadd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Ex2nDQDjGBhtS52QN80A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXxHmidzb4S/av
 caPXnr6NrEUKvPteIwpvua0bZWHBhiFKyRXC5IFqxtD93yobp7kUo+GeNIT4MbTuY+RuTFSy8NM
 NyEbf7JLMT+0uZ4BU3muAWPZ6rzZGM4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

The Gen1 firmware supports decoding VP8, but the iris driver never
advertised or wired up the codec.

Add the VP8 HFI codec code, map V4L2_PIX_FMT_VP8 to it in the Gen1
session open path, and compute the VP8 internal buffer sizes (bin,
collocated motion vector, line and probability-table persist buffers,
which reuse the shared VPX helpers). Advertise the codec through the
Gen1 decode format list.

Register the VP8 profile menu control read-only and fill it in from the
profile the firmware reports with the sequence change.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c      |  4 ++
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 22 ++++++-
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  3 +
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  6 ++
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 36 ++++++++++++
 .../platform/qcom/iris/iris_platform_common.h      |  1 +
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 67 ++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  3 +
 8 files changed, 140 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index f1903e028ea8..9c787339c710 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -29,6 +29,8 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
 		return PROFILE_HEVC;
 	case V4L2_CID_MPEG_VIDEO_VP9_PROFILE:
 		return PROFILE_VP9;
+	case V4L2_CID_MPEG_VIDEO_VP8_PROFILE:
+		return PROFILE_VP8;
 	case V4L2_CID_MPEG_VIDEO_H264_LEVEL:
 		return LEVEL_H264;
 	case V4L2_CID_MPEG_VIDEO_HEVC_LEVEL:
@@ -180,6 +182,8 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
 		return V4L2_CID_MPEG_VIDEO_HEVC_PROFILE;
 	case PROFILE_VP9:
 		return V4L2_CID_MPEG_VIDEO_VP9_PROFILE;
+	case PROFILE_VP8:
+		return V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
 	case LEVEL_H264:
 		return V4L2_CID_MPEG_VIDEO_H264_LEVEL;
 	case LEVEL_HEVC:
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 4b38af68625e..178de720246b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -30,6 +30,17 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_dec[] = {
 		.hfi_id = HFI_PROPERTY_PARAM_WORK_MODE,
 		.set = iris_set_stage,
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
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
 };
 
 static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
@@ -425,6 +436,13 @@ static const u32 iris_hfi_gen1_dec_fmts[] = {
 	V4L2_PIX_FMT_H264,
 	V4L2_PIX_FMT_HEVC,
 	V4L2_PIX_FMT_VP9,
+	V4L2_PIX_FMT_VP8,
+};
+
+static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
+	V4L2_PIX_FMT_H264,
+	V4L2_PIX_FMT_HEVC,
+	V4L2_PIX_FMT_VP9,
 };
 
 const struct iris_firmware_data iris_hfi_gen1_data = {
@@ -842,8 +860,8 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
 	.inst_fw_caps_enc = inst_fw_cap_gen1_ar50lt_enc,
 	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_gen1_ar50lt_enc),
 
-	.dec_fmts = iris_hfi_gen1_dec_fmts,
-	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_dec_fmts),
+	.dec_fmts = iris_hfi_gen1_ar50lt_dec_fmts,
+	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_dec_fmts),
 
 	.dec_input_config_params_default =
 		sm8250_vdec_input_config_param_default,
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index ba0be31efa00..1f210a9a9a99 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -105,6 +105,9 @@ static int iris_hfi_gen1_session_open(struct iris_inst *inst)
 	case V4L2_PIX_FMT_HEVC:
 		codec = HFI_VIDEO_CODEC_HEVC;
 		break;
+	case V4L2_PIX_FMT_VP8:
+		codec = HFI_VIDEO_CODEC_VP8;
+		break;
 	case V4L2_PIX_FMT_VP9:
 		codec = HFI_VIDEO_CODEC_VP9;
 		break;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index 699f22cc7255..07d128fe96ee 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -14,6 +14,7 @@
 #define HFI_SESSION_TYPE_DEC				2
 
 #define HFI_VIDEO_CODEC_H264				0x00000002
+#define HFI_VIDEO_CODEC_VP8				0x00001000
 #define HFI_VIDEO_CODEC_HEVC				0x00002000
 #define HFI_VIDEO_CODEC_VP9				0x00004000
 
@@ -61,6 +62,11 @@
 #define HFI_HEVC_LEVEL_61				0x00000800
 #define HFI_HEVC_LEVEL_62				0x00001000
 
+#define HFI_VPX_LEVEL_VERSION_0				0x00000001
+#define HFI_VPX_LEVEL_VERSION_1				0x00000002
+#define HFI_VPX_LEVEL_VERSION_2				0x00000004
+#define HFI_VPX_LEVEL_VERSION_3				0x00000008
+
 #define HFI_ERR_NONE					0x0
 
 #define HFI_CMD_SYS_INIT				0x10001
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index a1167ce524ff..88d625589eab 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -12,6 +12,41 @@
 #include "iris_vdec.h"
 #include "iris_vpu_buffer.h"
 
+static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
+					       u32 hfi_profile, u32 hfi_level)
+{
+	struct v4l2_ctrl *ctrl;
+	u32 profile_id = 0;
+	int profile = -1;
+
+	switch (inst->codec) {
+	case V4L2_PIX_FMT_VP8:
+		/* the firmware reports the VP8 version as the level */
+		profile_id = V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
+		switch (hfi_level) {
+		case HFI_VPX_LEVEL_VERSION_0:
+			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_0;
+			break;
+		case HFI_VPX_LEVEL_VERSION_1:
+			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_1;
+			break;
+		case HFI_VPX_LEVEL_VERSION_2:
+			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_2;
+			break;
+		case HFI_VPX_LEVEL_VERSION_3:
+			profile = V4L2_MPEG_VIDEO_VP8_PROFILE_3;
+			break;
+		}
+		break;
+	default:
+		return;
+	}
+
+	ctrl = v4l2_ctrl_find(&inst->ctrl_handler, profile_id);
+	if (ctrl && profile >= 0)
+		v4l2_ctrl_s_ctrl(ctrl, profile);
+}
+
 static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 					      struct hfi_msg_event_notify_pkt *pkt)
 {
@@ -161,6 +196,7 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	if (ctrl)
 		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
 
+	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
 
 	if (event.bit_depth || !event.pic_struct) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 47bca539d50d..13f94af2a9d9 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -131,6 +131,7 @@ enum platform_inst_fw_cap_type {
 	PROFILE_H264 = 1,
 	PROFILE_HEVC,
 	PROFILE_VP9,
+	PROFILE_VP8,
 	LEVEL_H264,
 	LEVEL_HEVC,
 	LEVEL_VP9,
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index a8170e5fa9e6..8d5692c82afb 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -293,6 +293,11 @@ static u32 hfi_buffer_persist_vp9d(void)
 		HDR10_HIST_EXTRADATA_SIZE;
 }
 
+static u32 hfi_buffer_persist_vp8d(void)
+{
+	return ALIGN(VP8_NUM_PROBABILITY_TABLE_BUF * VP8_PROB_TABLE_SIZE, DMA_ALIGNMENT);
+}
+
 static u32 hfi_buffer_persist_vp9d_ar50lt(void)
 {
 	return ALIGN(VP9_NUM_PROBABILITY_TABLE_BUF * VP9_PROB_TABLE_SIZE, DMA_ALIGNMENT) +
@@ -715,6 +720,60 @@ u32 hfi_buffer_line_vp9d(u32 frame_width, u32 frame_height, u32 _yuv_bufcount_mi
 	return _lb_size + vpss_lb_size + 4096;
 }
 
+static inline
+u32 size_vp8d_lb_fe_top_data(u32 frame_width, u32 frame_height)
+{
+	return (ALIGN(frame_width, 16) + 8) * 10 * 2;
+}
+
+static inline
+u32 size_vp8d_lb_pe_top_data(u32 frame_width, u32 frame_height)
+{
+	return (ALIGN(frame_width, 16) >> 4) * 64;
+}
+
+static inline
+u32 size_vp8d_lb_vsp_top(u32 frame_width, u32 frame_height)
+{
+	return ((ALIGN(frame_width, 16) >> 4) * 64 / 2) + 256;
+}
+
+static inline
+u32 hfi_iris_vp8d_lb_size(u32 frame_width, u32 frame_height, u32 num_vpp_pipes)
+{
+	return ALIGN(size_vpxd_lb_fe_left_ctrl(frame_width, frame_height), DMA_ALIGNMENT) *
+		num_vpp_pipes +
+		ALIGN(size_vpxd_lb_se_left_ctrl(frame_width, frame_height), DMA_ALIGNMENT) *
+		num_vpp_pipes +
+		ALIGN(size_vp8d_lb_vsp_top(frame_width, frame_height), DMA_ALIGNMENT) +
+		ALIGN(size_vpxd_lb_fe_top_ctrl(frame_width, frame_height), DMA_ALIGNMENT) +
+		2 * ALIGN(size_vpxd_lb_recon_dma_metadata_wr(frame_width, frame_height),
+			  DMA_ALIGNMENT) +
+		ALIGN(size_vpxd_lb_se_top_ctrl(frame_width, frame_height), DMA_ALIGNMENT) +
+		ALIGN(size_vp8d_lb_pe_top_data(frame_width, frame_height), DMA_ALIGNMENT) +
+		ALIGN(size_vp8d_lb_fe_top_data(frame_width, frame_height), DMA_ALIGNMENT);
+}
+
+static inline
+u32 hfi_buffer_line_vp8d(u32 frame_width, u32 frame_height, bool is_opb, u32 num_vpp_pipes)
+{
+	u32 vpss_lb_size = 0;
+	u32 _lb_size;
+
+	_lb_size = hfi_iris_vp8d_lb_size(frame_width, frame_height, num_vpp_pipes);
+
+	if (is_opb)
+		vpss_lb_size = size_vpss_lb(frame_width, frame_height);
+
+	return _lb_size + vpss_lb_size;
+}
+
+static inline
+u32 hfi_iris_vp8d_comv_size(u32 frame_width, u32 frame_height)
+{
+	return DIV_ROUND_UP(frame_width, 16) * DIV_ROUND_UP(frame_height, 16) * 8 * 2;
+}
+
 static u32 hfi_buffer_line_h264d(u32 frame_width, u32 frame_height,
 				 bool is_opb, u32 num_vpp_pipes)
 {
@@ -943,6 +1002,8 @@ static u32 iris_vpu_dec_bin_size(struct iris_inst *inst)
 		return hfi_buffer_bin_h265d(width, height, num_vpp_pipes);
 	else if (inst->codec == V4L2_PIX_FMT_VP9)
 		return hfi_buffer_bin_vp9d(width, height, num_vpp_pipes);
+	else if (inst->codec == V4L2_PIX_FMT_VP8)
+		return hfi_buffer_bin_vp9d(width, height, num_vpp_pipes);
 	else if (inst->codec == V4L2_PIX_FMT_AV1)
 		return hfi_buffer_bin_av1d(width, height, num_vpp_pipes);
 
@@ -976,6 +1037,8 @@ static u32 iris_vpu_dec_comv_size(struct iris_inst *inst)
 		return hfi_buffer_comv_h264d(width, height, num_comv);
 	else if (inst->codec == V4L2_PIX_FMT_HEVC)
 		return hfi_buffer_comv_h265d(width, height, num_comv);
+	else if (inst->codec == V4L2_PIX_FMT_VP8)
+		return hfi_iris_vp8d_comv_size(width, height);
 
 	return 0;
 }
@@ -1014,6 +1077,8 @@ static u32 iris_vpu_dec_persist_size(struct iris_inst *inst)
 		return hfi_buffer_persist_h265d(0);
 	else if (inst->codec == V4L2_PIX_FMT_VP9)
 		return hfi_buffer_persist_vp9d();
+	else if (inst->codec == V4L2_PIX_FMT_VP8)
+		return hfi_buffer_persist_vp8d();
 	else if (inst->codec == V4L2_PIX_FMT_AV1) {
 		caps = inst->core->iris_platform_data->inst_caps;
 		if (inst->fw_caps[DRAP].value)
@@ -1094,6 +1159,8 @@ static u32 iris_vpu_dec_line_size(struct iris_inst *inst)
 	else if (inst->codec == V4L2_PIX_FMT_VP9)
 		return hfi_buffer_line_vp9d(width, height, out_min_count, is_opb,
 			num_vpp_pipes);
+	else if (inst->codec == V4L2_PIX_FMT_VP8)
+		return hfi_buffer_line_vp8d(width, height, is_opb, num_vpp_pipes);
 	else if (inst->codec == V4L2_PIX_FMT_AV1)
 		return hfi_buffer_line_av1d(width, height, is_opb, num_vpp_pipes);
 
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
index 2085e316a6bd..684b459c0cad 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
@@ -66,6 +66,9 @@ struct iris_inst;
 #define MAX_SE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE_AR50LT (32 / 8)
 #define VP9_UDC_HEADER_BUF_SIZE	(3 * 128)
 
+#define VP8_NUM_PROBABILITY_TABLE_BUF (5 + 1)
+#define VP8_PROB_TABLE_SIZE (3840)
+
 #define SIZE_SEI_USERDATA			4096
 #define SIZE_DOLBY_RPU_METADATA (41 * 1024)
 #define H264_CABAC_HDR_RATIO_HD_TOT	1

-- 
2.47.3

