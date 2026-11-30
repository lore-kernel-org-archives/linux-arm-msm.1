Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035547;
	b=lEuSxfEp3MYh6uKBRvq+TxnXSp5mYICDhDWkRoA68qEVA+1sMBR+0CwCCkW2U4OdLh1D
	 Ce2qh/MljZuQ3GnmJQRojKHo0hYDs+ZWbTgI/YJC1PGwkwgnCr3m7eXqKAzM0mKSbrI47
	 +FJPVI8pP84jtqF51oA9+qYd1JPntmearp0Qq6HutQ7mZctN+ZjJIirUFvLbU0ZEAkbY5
	 ZBBO6uerzxRXLdlz9D3SGJfeV6l3Vp4H4CGg4iI6GqtmKWEEexBdMG7D4FyrR1k7qeXFr
	 LOn0Sn3v0gVeg+x0lZNflnMuE9JM+wWLS06LI4Vr2tN1/yrtK2Fc1Kovkj6s8i98JrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nOPwGLCXqX9LRAFPU2+ORy7Rz7P+bvzHVnFQMeLUsZI=;
	b=CoOxadha9LMa6p1wLR7XjgCJl5fvCTPzRFJgGVxATRAt5ZT4L8WTib1IL2t8N48mtEnZ
	 huvUNBKAi/rRIItVHUilQCsiWDSQqweJCBdj5Edu8N7NGs7Grrq8QyvClYJtZ/ioNkiM+
	 keGONwzcAPtXPPttTWzi8XMrWteuyM8NdumTtShRJLUyh5JL10qbC3xfD+vwvDDBfvwNK
	 GIBcGEYO/TvqjOKAY42Y6KSUF6J3ntP7TXSTMK67wR9/9xZeSCds4CHyC9vSMBaNHaFC1
	 pEa64EZ04RgC3WCC25QJdXSHLTCKSArdNeqLzUfqV0nEPol98/091PKKStHA2Hdg9Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="md2G024/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Z/Z+jLT1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FC7606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FC7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=md2G024/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z/Z+jLT1
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Ur3B2612611
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:45:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nOPwGLCXqX9LRAFPU2+ORy
	7Rz7P+bvzHVnFQMeLUsZI=; b=md2G024/6352vwGzX1IZD3iQzfVKYTtf+TFnbV
	OhqBj8Wfpev+V+VR2huDm2BYXUbYgUDEjxbFVNLHQgZMyeht6OuE79U2gzZD3c3z
	Gph54gHzzsgnap8kMi73AHYV1o+Za/lpddgbYdPD5WX9Wfg8teWOrghuoI89ablT
	eSy8/+SUDCszbwgrLzj7JcKjyPIYiQr+nK4DCGTZ6Tn5aSwOJOu5BOUyc09ggE/I
	2OBHmWgNPnxI5avqlynICrGuzKDrYh/QzweLnNMW8kWFeXL7EtMVnfFv963guCCk
	OkpYir8n4TABGXMD8jCyEyEzUVNx6mQyLvEuBvxmHRBeMjfw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qus91t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:45:46 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a0619b1fe5so8356271b3a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035545; x=1796640345; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nOPwGLCXqX9LRAFPU2+ORy7Rz7P+bvzHVnFQMeLUsZI=;
        b=Z/Z+jLT1mTzvjE/ds4rMDyVdvHa0MtRscN1VH83s0FAiA35bkggtuRUgzwEOVcDKzQ
         0fqnew/pnMJkrBaae94NXcD9ovm5yyqfBC4ZFUyE6mUUm3yJ47NXwMEY4XEjTeBh9VpS
         M+QJY8g56KzkFb66QLvT12D1NhCvBH5dJI1XotObfKTbW1UuXIodse7qvra4U3O784gA
         fvPdY9YnuDTnCjd4Jl+tnPJGKdSpZ5tU/Wt6ZQdLh4EyosPDiXxbGDfSFBelYg6Ns9D9
         EKSw6hvZdSgpteiyHfp+k0o6+KSvwVlDu7beWsGZs5FgatxvuVAC5FkwMnCW+DmZ4UVg
         W0ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035545; x=1796640345;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nOPwGLCXqX9LRAFPU2+ORy7Rz7P+bvzHVnFQMeLUsZI=;
        b=PTBn+6wKhzS0vYaJbIQw8a+TE+eSjdr7M2DPm/SwJMUOYXW4RY84gl4LCDRGONBScW
         ySAvsR5CDEO+9cNOPEq+nYIidfwgMGqMCLaei7O+1LlXtdBWycFTr2VTXp3+ztcPiURO
         ozIRyxWVCFWzfg9+DJhifFhUFQh/3Q553vTSESbEaVDvc2S4Y+gYry54TGqdo4Y27sHc
         KCq9jTCzt+RgBQ9eUGh0YwodFKVXhX9gmt/8mMFzwE9hpYfIiaVRwLFEanetm/ARL1Ia
         1OumnKMN5nuaE5FKTChH4CjrS4HmYLsD6IaZfA2VWSg/1kjttKJV7wv5rBQYm3qmQYqo
         8Q/g==
X-Forwarded-Encrypted: i=1; AL+hErEKwpuZFHWyNMnDmD7GKrNmxttz5R5MCpMhOOHXVt5nEPTDK4BjJS/RsDsLIqMX91qhA6tfUBE42bFaybOO@vger.kernel.org
X-Gm-Message-State: APuU4Z/LhSPF2ij97PBV+TbDJJxhtiT4ptksluUl9b6NUuPhhaTfp6UT
	ANfNHDN5Zorinrms+cYHPY4lTlFMBBlq3eI0iikfP8C2JlAUm9GDB1SCCr4OXry3X+lDHwL5zEp
	x8OtBcn46Do/eZ4sIHPnj5x5vWm7bJF1jQyjx8H9+WrTgZP4SIa9iPZHo/whQHRgsiDFF
X-Gm-Gg: AZFdTZcNOPsXt2FvdUHAyEirFdILKOfZj1VTkEjfmk4Wuxoovb5P/SP2Pyi0Q0ln6vl
	0lwk1me466eV53WZH+smtWRviOVzLIzA9AJv7C1QFNVxd3t/vyr3Zz6VW9JTZn75Po905tDC1ou
	/J2yedASi3FakIZZWkx3tin6NyfqTb0KEgNXZgWzL6olsnG5Dm4Pk84CCo51jDSSSH7QjSF1Si9
	GSPxFkzXwaXClPsgWpAWZy9tMJJrSlWwio6+pU4wLX2kKb3ZYufLrsSDkwy7MLfiQ6f9bHY7A4V
	kr3LWGvajPG9vSiRsktEXoJvG6nMUQDOF9bp+G8JzNDUPHLpZ7KgcQpU0uQ42gCbgWq7c9AzZsV
	88LOIfH85NmDXfCoLFpD/n152/UQVhXOjMlapDtvvjvZo6qYSiWAxGrZDNCxIGhwfpLuDVXoCAE
	yb0Bm//fs=
X-Received: by 2002:a05:6a00:bb8b:b0:886:281c:98dd with SMTP id d2e1a72fcca58-8c87c09e5edmr27980580b3a.26.1796035544644;
        Mon, 30 Nov 2026 02:45:44 -0800 (PST)
X-Received: by 2002:a05:6a00:bb8b:b0:886:281c:98dd with SMTP id d2e1a72fcca58-8c87c09e5edmr27980562b3a.26.1796035544152;
        Mon, 30 Nov 2026 02:45:44 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4af1fsm17707924b3a.28.2026.11.30.02.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:45:43 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:15:29 +0530
Subject: [PATCH v3] media: iris: Retain firmware confirmed video_format
 across GOP restarts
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
Message-Id: <20261130-read_video_format_from_firmware-v3-1-338b8067b54d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMhTDWsC/yXNQQrCMBBA0auUWRsIqS3oVUTCJJnREdLIpFah9
 O6Nunyb/1eopEIVzt0KSotUKVNDf+gg3nG6kZHUDM660Z7sYJQw+UUSFc9FM86etWTPovmNSoZ
 iCL1zOHI6Qqs8lVg+v8Pl+nd9hQfF+ZuFbdsBrgsR84MAAAA=
X-Change-ID: 20260905-read_video_format_from_firmware-ecbb322a6fd4
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org, Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796035540; l=4697;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=vpCFXqXXLWw5w4kKqPDi9gk6ThCV2yrFkxO4mEYs1P4=;
 b=Zgqsz9Sgiwggn6rO8Mq4vcTV0P19gJUUnjMrcuzYTlswFXT2ov+r2lXyXwec2ANAt3Fr8aCg6
 u7OKkfVOB8lDd2aCZJDQAmk52ZR3HkME0QXJ5jEA6pJB2wZMEJ43YCX
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-GUID: sDMPMEy_WAg_xkmpSbP2d-r4vdZhJRSk
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d53da cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=UrH_bzIhgnSsKCIZztAA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXy4mQkYh889H1
 UaYgef/4+9tDBu63eG7WRQnEiFkW4VmIEcaPv5iFENp17D6sWcznxrkAoHe5BuRj6Q2loZA8TUT
 4Nc0BlhlTdIRfoZhYQUobk9/iHxULqrgBLi2RfKX0AKjCIe649RsWSf50e+c6DOnwzu31445DJg
 hT/0SfrpD03tVU+KwJc4qD4jm9Zbyna6qgxWmjlVF4LED6qo87W6gaUPX/HIUZ7zZ2YbqZ1/pS/
 6QZsssxLTbhdRwMVPrVJYyRYoX6DjDxEQP9PJeP/alngI8OAufrw/LKYzn7A2jf3GHf8qpK/ENU
 9Nu6A2wc7cMRV+9gyFcS4izmO+sqgtVo6KaUpG6BVGiphwtnZBdySHlxHb9bp01iBFbh2h6YsMy
 SiTZLANUEJtjysOwzOrY0jWbFmCXEA64AtC/wDRsr166/q2nTD+sjApplXE8BWLvLRPStc/1FnU
 5oQ8L1oKFSe10f5cQfA==
X-Proofpoint-ORIG-GUID: sDMPMEy_WAg_xkmpSbP2d-r4vdZhJRSk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX8jhXjU7Faixm
 VeNddCmGYvMix2htJEgjrvnqLl5lnU6MZpy0F7DDEqkS+qYA+KJwC0TiDQkQlddsLTl+foWdVnD
 jJWOlr8GShXq8sEw+Bgmd3NeoxQpG+k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

During speed-based rewind, the client restarts the decoder queues once per
group of pictures (GOP). This is because playing a GOP-based stream in
reverse requires decoding each group forward first and then showing its
frames in reverse order. Each restart makes the driver resend the colour
info property on the bitstream port, which firmware always treats as a
sign that the stream's properties may have changed. The driver never
stored the video_format value that firmware had last confirmed, so it
resent colour info with a fixed unspecified value instead of the real one,
and the value firmware received kept differing from what it already had.

On every restart during rewind, this looked to firmware like a real change
on the bitstream port, so firmware sent a settings-change notification,
and the driver treated it as a dynamic resolution change and paused the
port. The client then removed its buffers and built new ones for a
resolution that had not actually changed, stalling playback once per GOP.

Store and send back the same video_format value firmware already confirmed
so both sides stay in agreement across every restart, avoiding the false
settings-change notification.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Tested-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
Changes in v3:
- Added fixes in commit description (Bryan)
- Link to v2: https://patch.msgid.link/20260905-read_video_format_from_firmware-v2-1-21a606cdd288@oss.qualcomm.com

Changes in v2:
- Updated the commit description (Konrad)
- Link to v1: https://patch.msgid.link/20260901-read_video_format_from_firmware-v1-1-499edea4d200@oss.qualcomm.com
---
 drivers/media/platform/qcom/iris/iris_hfi_common.h        | 1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c  | 3 ++-
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 2 ++
 3 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.h b/drivers/media/platform/qcom/iris/iris_hfi_common.h
index 16099f9a25b65..9bc5221bd0a97 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.h
@@ -142,6 +142,7 @@ struct hfi_subscription_params {
 	u32	fw_min_count;
 	u32	pic_order_cnt;
 	u32	color_info;
+	u32	video_format;
 	u32	profile;
 	u32	level;
 	u32	tier;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 388a36ff2b07b..a43a9d7687ad7 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -358,7 +358,7 @@ static int iris_hfi_gen2_set_colorspace(struct iris_inst *inst, u32 plane)
 	struct v4l2_pix_format_mplane *pixmp = &inst->fmt_src->fmt.pix_mp;
 	u32 video_signal_type_present_flag = 0, color_info;
 	u32 matrix_coeff = HFI_MATRIX_COEFF_RESERVED;
-	u32 video_format = UNSPECIFIED_COLOR_FORMAT;
+	u32 video_format = inst_hfi_gen2->src_subcr_params.video_format;
 	u32 full_range = V4L2_QUANTIZATION_DEFAULT;
 	u32 transfer_char = HFI_TRANSFER_RESERVED;
 	u32 port = iris_hfi_gen2_get_port(inst, plane);
@@ -806,6 +806,7 @@ static int iris_hfi_gen2_session_open(struct iris_inst *inst)
 
 	inst_hfi_gen2->ipsc_properties_set = false;
 	inst_hfi_gen2->opsc_properties_set = false;
+	inst_hfi_gen2->src_subcr_params.video_format = UNSPECIFIED_COLOR_FORMAT;
 
 	inst_hfi_gen2->packet = kzalloc(4096, GFP_KERNEL);
 	if (!inst_hfi_gen2->packet)
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index f0782c4b1e6e8..0c4ee6361e403 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -581,6 +581,8 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 	full_range = (subsc_params.color_info & 0x2000000) >> 25;
 	video_signal_type_present_flag =
 		(subsc_params.color_info & 0x20000000) >> 29;
+	inst_hfi_gen2->src_subcr_params.video_format =
+		(subsc_params.color_info & 0x1C000000) >> 26;
 
 	pixmp_op->colorspace = V4L2_COLORSPACE_DEFAULT;
 	pixmp_op->xfer_func = V4L2_XFER_FUNC_DEFAULT;

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20260905-read_video_format_from_firmware-ecbb322a6fd4

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

