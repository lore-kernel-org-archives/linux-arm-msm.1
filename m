Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593230;
	b=eli4vlIRD/N/M1sBlwBOj7o5d1d5aDTn4iafQaHhgJj8YosPNg7RwE69FrgiF0u9MR2Q
	 mPE7FYiPTWvDW5QrTuXu+VCK6sxT1874PrAa7w+zI6qhXzDS8IOS6gzT+SYX45PeUlYNJ
	 STlYqhX3mln9KpJAbR9AySPV/FJ4OwgSK67GmlDiWPTaC2QVZBgRHyx9nGcwvUI2Tswnn
	 zkdson9WVOph93hNuxj6q6aj8JNBiDhzyMd1ZgQIPr/Wx/cQXN8DBdaANAX1nxARjbco+
	 HWLXJWTZK44hioPpDAZiJrQoCzg1nfjmBLljoS0pvxhfHqZV+Y0tFZ2fUrkX3+vqwQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yXUIyEFedFFA8uJBpFH188FKR33uBVvEbD6z/EMMoC8=;
	b=pLCu4WODicGNxEGKI/bv21Ogsz+JydwUjFenjHknfNQkDuEY5Pnt6W0SpdGrRZQC9z9Q
	 O5eDM4iISOoWylfzbC0Pqg+DqcznDUUmSWobX0AOJaCZpqhszdvz73jd4iEko43VR6T0W
	 wtES1jphhp9HZT4aKdox4gOh/RebqpOq1hnK8hlIuWb1oRb0tdboX4x5KYWOhJGdWOmqy
	 BSLNE7fjt+aNtEAM+iL0kIGXnlnGneua/woJdz1mOgUAjPdDDGCllUBGGlQP8KZG85alj
	 QraxDTv/nPwOAA2IgBQP8dORBEj0C902pX9g+k5okrEKFWecCt+qtK/1X5mn80+wALQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h6kIt+rX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TjgBqDBc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F972606A6B2
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F972606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h6kIt+rX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TjgBqDBc
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4nrA3006495
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:27:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yXUIyEFedFFA8uJBpFH188FKR33uBVvEbD6z/EMMoC8=; b=h6kIt+rXKo5zOTXg
	lJnR48jzvMMYo0S11ASrueGBOLNl0GWqycFfb5b5kWRVED9Qfyyb0Ks7Ay8VBCOL
	NZXpGQlewMpWrD0hgI7ZYdg4T91iSIpjN87ozloNW8tfhJyaE+JUrOBc7eua8vOj
	2/S7sDb1Z9MuQq/lIJ5qGac+ThDeKaMu7bS6UT6y1fifNTn+xctqDI9l8mzmluos
	6tUTkIYctna24HJUseGJidNvfwkFcfzcCoY81COMwZqFxH/oG55pV8dncpJ1Xl3S
	DPqN1hksmCIl9L0HObxomJfrEZY87vZEkjjXmrgbVErnqIu9NM4zWD6AilC0wMbt
	hlxqTg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryg9ba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:27:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b0b5cdadfso170394185a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593228; x=1798198028; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXUIyEFedFFA8uJBpFH188FKR33uBVvEbD6z/EMMoC8=;
        b=TjgBqDBcTH1nIhWdE+z73W7I6Toge8FziFUhPm/vGF0dMWeT5Wj5gef7XvFFUcJD+3
         a7gyI6lFUcTvzWlzVW7q+Ljmzawyw43UA05ZMu56gMMa+q74NmFkI9C+Usb+FKrxRb2B
         POrKSOH6JE8L9boDj0k10fxYkQ/mPL9du5dXry9IQprGD9xmh/uAA3BDNNeZjFoB4o2H
         Ytsxbcu+SIdeCWox/E35PbYunIt15zOwvLK1Bd9QlQGlSg9pIhwO5JmOxgbzpqX8t4wE
         G+sFyZDznC7KIjZe5sO6O7dzz7/WbY7C3i/d+793BIKMe6ETNMMSw0r6iUdKvJ7ZYnAm
         3zFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593228; x=1798198028;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXUIyEFedFFA8uJBpFH188FKR33uBVvEbD6z/EMMoC8=;
        b=wtehBvawWIahRl6Wsg5UNPOcY8oH/ZVd8DHJYM4885DMM8QRvtPBa9sqUuBXqX0KM+
         qSdA026U16HEO4+ONy+TuSy1JRAI6u6w4mdIiUbLjqMK2pfrwWak6jHUSL0rutFLOnXE
         zGlT6oUoTIfxESZy0jpPpA8fQGzY2WS9pSS/RBbMXrZyHWHVhIXob34s84I6wMVjXYC9
         9xzZVwhxS+9+CO7imP9kJCrIkgEqd0qnf386E1UiY9+vBmCvbhSr05Z/uvYZ0OmRwHxO
         jFyaI7JpVGDZuINMDxy7vyOQs4JeonjzUvPdDvaP1a/4Dr7/4gp1do5slcgfUOYmItWx
         xibg==
X-Forwarded-Encrypted: i=1; AL+hErFc+u6+TgAg+KM9c5YZtIvWZUio5nUFZLVPazIxovkibYDL4SMRgDppiXRufYLIVAu5qi+ff32nlCOCI0EQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGvh2dXh+AM1B94W6x0nS8r0R6Jc3VsBvP+9aIh/W/2OTycK15k
	jP+Tpn2UUB149O6MH82fYHykoX5xmBomLHk5Riw9tRQLPluSFpFSYIPObs6/zVUVrVFlC/DmW1f
	at9kcSH3gIaz635rH72OMB2ZDlmejP9qrtWbEZ19DIpqs93JhJP3wsBYVgsM13iR2XVNF
X-Gm-Gg: AZFdTZeM6EwYVUvpSk1+WE30OEe8sEfPQ0Tiv9/Rz9VLsWpMF9HNjQgm0GMhcuvtfrE
	7xXeEiP4Z282l+Mr54fIaxxWpFCIqpKDDcjOeheWS3CTlKRabTYXGf9SaGg+P0LCppG+OX9R5EW
	0kbJmzQ5ePSYZmGmp8jcixhhZkY4O3FsVQGl3Z3vDEP9xUwjFpR1KOwsGke6tAvTsu/wZHJTIv/
	mu/hX8hOeT5VQPbsZPTxQDrtBjjHElpm+Z1wKeI9hMhdsBaQDPdp15YOD9NvRzR0ZWyOyxchwBg
	bzIP804YRgo7oQgd+tXG5Qxv4VyW6hWTMBGmn6+207mp0KOtawSK/lQD4I84vzqcY6yWGxWjXFO
	DW9YKDAL7/UeBFywGWV5X3XR53Q/eAlHXjfI1QP8aZ/qxAZaPJ8xhkRz8OSiNmUJjox2D5+eQmn
	p7oUfSo5j/fVObuysiKPs0en5EQNq/PoIXMFco/OYzcXeXgkmeLydjCYvLi7EvKaQb8rIxKUOI
X-Received: by 2002:a05:620a:179e:b0:93f:22af:ccdc with SMTP id af79cd13be357-94e6a7603f9mr1198596585a.4.1797593228248;
        Fri, 18 Dec 2026 03:27:08 -0800 (PST)
X-Received: by 2002:a05:620a:179e:b0:93f:22af:ccdc with SMTP id af79cd13be357-94e6a7603f9mr1198593885a.4.1797593227707;
        Fri, 18 Dec 2026 03:27:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:44 +0200
Subject: [PATCH 03/11] media: iris: use the HFI 4xx minimum buffer count
 after a sequence change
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
Message-Id: <20261218-iris-sc7180-v1-3-2600d5dd35b2@oss.qualcomm.com>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2674;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Pucer/1CLM6/5xEJmMKG6FrWHYs4vmCsgCdnBlHc5+I=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJRh/IugvmjijX1fwGoMriCg9SbuZ6A651J9ou
 Acw4/ecTy6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUYfwAKCRCLPIo+Aiko
 1U57B/0QAVF8rTacR7hTjgeka0p1fq7OkTpS9Qps7Un2Uan3sL0+OXtLlzNEhEE9sUSzDdaajjO
 yV4X3oX+EuCr1w7dnR6Ndp3dMtEDri4CKkzMff4U8kM5Iw0oV+MB+Q6erdVkJIczSMVGgTJa6Td
 tG8t57SvK/zdzAGCckrKteID87Nx0JkIOGm2pGUa01mPq7lxc/cnuGkYvRH0yZVrf+gTeRMVb6b
 aQ8UFpFv8zbESHDM3oRxX6aBnOGYwcHKeN0IWGSOjhATYXwdNB4yUNUTBzy0gfG6ZcVsJ4Vzhub
 bjS5y1jXtvF7k4+YfJlBNjgP85ewG5hfNRczIv44yjI0Uy6y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 0BumHU52madPI96WmmsOuhNTUt_CcWdt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX8rmoG7OjM1MX
 7X3tSo/Dhr/xBJhwe4YEJrg2nB1lKStXC0lDFB69+v+iFYLJ8ZxBQHSwugyMjI+54lSP3GUOZiW
 69IoHjeqz0FGzM/8z9x32itK0/cZAPL3rRbXN5AzgEahYd/s7EY9g8aTFys9QaW477FKWaMzSFO
 F4K94WjCMP0/MqeWkZmBpl9z5DRRlu23FI+K7sDRTJ4+8WjNFr/R5EFAXpQpVxDPePtm4fUOS/c
 N0xh/9pvHKlE4yrRIEQtyyZIBCEvvdghq8oVEfMGIfFYzJzRbkWguZmolDyPyG/5Zh5YCW3ZyAw
 HlFRGeqB8BVs8OLug8av+zgc7cgxyNSqwARMkhgqqvo5pu4mKAHiL3s3QtFn7BpQv1Gn+/u6mLQ
 xIM1i5/aCM0Ly2hAx6RHl/MfNx/KISxLaSKmNuyS3tBv/RMmliVjx3jkz0jA9rrXDaVtUzXSnSk
 JXo25EdXr8721W/Wzyw==
X-Proofpoint-ORIG-GUID: 0BumHU52madPI96WmmsOuhNTUt_CcWdt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX/IIm4WfqhaxQ
 KlYA/qv42vigVDBDPxZEsSDoFh72UtXvlQ0jUpISggwyNSvA5knFSOrRwhOr3piAke4Is1UuJNj
 W0UM1QH0jG0jjhEfn2lmhmyThGAHYT4=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25188c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=7rZOKkeLVQi7lGMphp8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

HFI 4xx firmware (AR50, Iris 1) reports the minimum buffer count in the
hold_count field of HFI_PROPERTY_CONFIG_BUFFER_REQUIREMENTS, count_min
holds the host minimum and is zero in the sequence change event. The
event parser also always reads HFI_PROPERTY_PARAM_VDEC_DPB_COUNTS as five
words, but the SDM845 firmware sends four, so fw_min_count is read from
past the end of the packet. The driver then programs too few OUTPUT2
buffers (4 instead of the 18 the firmware asks for on SDM845), and the
firmware crashes as soon as the decoder output port is configured.

Use hold_count on firmware which reports its buffer requirements, as
the Venus driver does for HFI 4xx, and ignore a DPB_COUNTS entry which
does not fit into the packet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index ffa98139f0eb..b0e275125e3c 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -19,6 +19,7 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	struct v4l2_pix_format_mplane *pixmp_op = &inst->fmt_dst->fmt.pix_mp;
 	u32 num_properties_changed = pkt->event_data2;
 	u8 *data_ptr = (u8 *)&pkt->ext_event_data[0];
+	u8 *pkt_end = (u8 *)pkt + pkt->shdr.hdr.size;
 	u32 primaries, matrix_coeff, transfer_char;
 	struct hfi_dpb_counts *iris_vpu_dpb_count;
 	struct hfi_profile_level *profile_level;
@@ -79,7 +80,9 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		case HFI_PROPERTY_CONFIG_BUFFER_REQUIREMENTS:
 			data_ptr += sizeof(u32);
 			bufreq = (struct hfi_buffer_requirements *)data_ptr;
-			event.buf_count = bufreq->count_min;
+			/* HFI 4xx firmware reports the minimum count in hold_count */
+			event.buf_count = core->iris_firmware_data->query_buffer_requirements ?
+					  bufreq->hold_count : bufreq->count_min;
 			data_ptr += sizeof(*bufreq);
 			break;
 		case HFI_INDEX_EXTRADATA_INPUT_CROP:
@@ -94,6 +97,8 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		case HFI_PROPERTY_PARAM_VDEC_DPB_COUNTS:
 			data_ptr += sizeof(u32);
 			iris_vpu_dpb_count = (struct hfi_dpb_counts *)data_ptr;
+			if (data_ptr + sizeof(*iris_vpu_dpb_count) > pkt_end)
+				break;
 			event.buf_count = iris_vpu_dpb_count->fw_min_count;
 			data_ptr += sizeof(*iris_vpu_dpb_count);
 			break;

-- 
2.47.3

