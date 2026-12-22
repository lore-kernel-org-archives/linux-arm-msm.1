Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942988;
	b=khtl9kDlCheXt3InybGduFMVD1EpUxDEx0YetxOmULGIe9FOTzeL7VzLi9ZF4nVxHqro
	 WLdahwAE3+wpw5AtVW/IY6V1vcKSqteGAQ8LhNPDjwaO5qaUzTxPJ85C9lk6AiqmaUTIN
	 3brLeVdmdS1AZ+1+OjcZq7qACCiZD13vVuU3iuPiBkJwyvdyg6qE/tlBl4+8FkhB8YOkS
	 eisztjw1xmHctmbxB5GUGc6htejV98xTkyOOUoqDyH9DG4Fuj0nOl5PoN5Q2tKxdzVGTo
	 /Ca2JLmR0YQOw97tCYOp4Uy6G0Hu8gOOD4us5mYuZ4Hog1pu99+nbbs0yY5DzMm1+PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942988;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JbsRb+SEmURxELNJ/Ddu/p+HK0U8svoxLCok13S4jwQ=;
	b=TOALrtDPwSWmsOQB6GVcY5Hxx/UjlRToLu6TQByoB+Zw0KlAmfZtOg7vgg1Ljvb8oRzL
	 9fTDlroK31n4fNuuJNIrIo/1/AboMOOWLQ8YYZUqhPWXoITutkrIvpffOvsLgUgd/e4hd
	 VOfUiyAkpwq/XcCBJQ7mmIJd99svuoZe/IcAOtX8SPp6+nFLH0uzHXCTIj4Puo0KoTQOH
	 5/H4SJcR7sgoaFO2huJ+D1EuplLyQkUZzX4LCQktHgzh7Of45Njt7tpTiheohB0taVDBF
	 S4fSoEeEQanbfLwgokc7xO7y+DRvwqUyU39lF3TnJBDuRR8/W4ZJyp5m5M9XCPAsUkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="c8/tVRld";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y204xRCr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F90606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F90606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c8/tVRld;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y204xRCr
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCaE0n1541567
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:36:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JbsRb+SEmURxELNJ/Ddu/p+HK0U8svoxLCok13S4jwQ=; b=c8/tVRldJ7W3kjYY
	UqgbhPpN6WYFHUaPt0rOsBd09vJX6klCCZQUYeu9AQjx3blCwcmwtvuN8PTZWvTX
	QR20AgXTu6T8YDSosn6W5VricHoWxdRip19zL/pcVJdni4k5ORCPWLVwhqsapJX+
	g1U9TPVBO/WByzDbRdiQ5KSJ7HGLBtbtsx2jddqPH/OSYfdY344rJeaI9JROXn65
	5+DIt22/WQPH0SIywIA+QnGPCoE7VNvgtZMtBijhuJVwB7YwwdFyuJipmDW+Ri+m
	CwtFVOTZ1Jay4w0f4qWXoEtz2TmV2p379vwtnSy9CRfIdXSg8c2L1XdM7sR99h6q
	ztuYJQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0ub97s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:36:27 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-952cd9b0194so144624585a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797942986; x=1798547786; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JbsRb+SEmURxELNJ/Ddu/p+HK0U8svoxLCok13S4jwQ=;
        b=Y204xRCrmrP875FijsmIAR9sl44dTML6gRbi2C7acfTa8m93BzfE5JXzJ2YzwqxeZK
         NJ8N4wy4dGav9pLT1B7HHFZLFaz8Q1IXVvoapk6Vi5dVwYhX+oXOz2LpAStqtor2/uXs
         WUc85f2aPMwc+RrI+UCQ+Z749U5HyXqm1JUzIrbgY30+IRsNbtw9hE05e4+83scSN5pO
         NK3prrhqAEMtx5YVVjuiKI6o036RqOqdZWDw10EnZwnGI8lpWjFvmoQrxm+8TsNOYRup
         M/tKeaI69ySbvw8rBuQ8YcDiMCtHmRBo4mJtaUqLT9+gnFBgDbWFEuQH80lrsR86shmg
         tIUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942986; x=1798547786;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbsRb+SEmURxELNJ/Ddu/p+HK0U8svoxLCok13S4jwQ=;
        b=EZyKuIuvfkgkbuxEfcQeWGxUSDkrhOoajle2aFBgHA5RrrJLefLeSOxGPQtxSqoqff
         PCqAYHDKCzjG0lvLxwv9hddb6Kky8tOr96V52aqGGRxUG0HP3tCry+NAEg7nZO5Pd8c6
         aFwogN0sgIoJL1+FJq3C2yucHddATErPJcSFYgMTmghuD8Lxc6ksREDXmaGMhbp7TREX
         ofCH6phV/g7PoJQE9uPuutQ0YDa9oiHVujMYtqMxBwq4hXAIRZ1CKaqCX+obEgCjOX0l
         pK6KI7v9JXYxnnPStdpKs7r4wLDMfnavImJefnNomOHXgoG81DRasYfaxZiKIw3SF/q5
         +fSQ==
X-Forwarded-Encrypted: i=1; AL+hErGhSLBHWuXMTLsWiATaoB+RaKhPpMJiD9b3LAJtT4rXwavpA+g/r7foPazSV6oE8g1kwzy8FriCZFOq+adr@vger.kernel.org
X-Gm-Message-State: AB4q+uHJC5K7MkGqsJrU0Tk/kRfXaj+UzMdrrSI7wmPxnYPnv8C93y5u
	zllhGN3ssfHf5Xkz8ATFkC+VlmRhTMmOjwQwS7p6NTC2vxGTu1+mCxbUBUX7ScIW2KkOT+rpG7C
	Ez5ykwEUJNB8ctMIp8LWDIGmH1kAjG7Z2MibvlUmu79Kd56UFwUorgb9GJgLwR+0LUJme
X-Gm-Gg: AZFdTZfMrsHXrKbN88eXd6JYEZvGkFg9Iyt4/3GSBoBjGrwpkZtuR6KfWAyyihVtkxI
	bc8FVRwA2Ro86nIQuFWkQDX3PLbGPGVP++CN9zOalcqX2dNzBsAf3rFnD3eLcQxjxBjceSyCsag
	qcMkKSeM0mJ/76Cw4cIJQyY+77Z4BKtDVX9NGhH15rIUCAP0vthXzKppHoenMyP3NJFfSgxR/Q/
	UXPhCb3WBz+fx1i+/KnQsCtMAd9TMVmCD7UDe7DdiIil5Hh1f885023u4d5UqpDSs+FpsKkaw9m
	AubDgq3+MZrP+Ej4w69qnIkgIRwKrV5u7xxdAfVurP1iHQCIoLTOnzDB+e3bgadfSVbJnaDl4u0
	WMdfoSkHgvTfURGOSU9RYx4+iYTdoQ0Kv94RkcCMbdWkojHI4KxI3dACez196EH04HVb9wxn9dO
	Pt9rZQq+2wN2rUEcmOJXhfBeIlca2rzWL8E3BzbkqhJiieOdiZben4jTmtsfHTCGdFbHqv7dTg
X-Received: by 2002:a05:620a:aa01:b0:943:faab:aabe with SMTP id af79cd13be357-9562cf8e65emr234740885a.62.1797942986046;
        Tue, 22 Dec 2026 04:36:26 -0800 (PST)
X-Received: by 2002:a05:620a:aa01:b0:943:faab:aabe with SMTP id af79cd13be357-9562cf8e65emr234737685a.62.1797942985531;
        Tue, 22 Dec 2026 04:36:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c58b62a600sm1410100e87.13.2026.12.22.04.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:36:24 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:36:16 +0200
Subject: [PATCH 1/3] media: venus: fix H.264 encoding on HFI 1xx and 3xx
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
Message-Id: <20261222-venus-venc-v1-1-4ead6eabb812@oss.qualcomm.com>
References: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
In-Reply-To: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Mansur Alisha Shaik <mansur@codeaurora.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1742;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lr5uL8Fy3wM9/55dnX6QmbnOv/FvT4dRoovOR2wMl80=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKm7ED68HuTkj0qkAc8ifZGL7lX5mdPLsDIRGI
 47LKy/HFJSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaypuxAAKCRCLPIo+Aiko
 1TvxB/9c9P0E85OW1t/g92uAQemNLC8RSHpqcTtOajEKPsU1Tc/0ueHHyp1l7TgWDjUv53cr3Ig
 rSvShURbBr2UzhF6av4m4ntKQFi/x8lnt/dLR+wiffEvzwmCIh3BQhqBA9IzhxkRoEieXHcQgcP
 PJlGMWxvUchWrK+/ZSeKHqckbGSwtVLIMA9RcvFBAq5y4ouvk6q48vAYintlOUE/oR0azq1TEWb
 6g3BwKWpNpTuRr5B5xR64ewb4rDUVIQ5RCW2gffuNH56/3dq9wtLmRZCwHNtYhsS1T31bjKL3+i
 TeQu3l29bqHRtEHSKH3keDpn6CEVEcwXiglh2guXwTTev8ry
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: tSswbo6tjtv5wfmp1JtNItmRxvtV4Vi6
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a6ecb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=xYJanfeXbqToccHvap0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX0rvimIq5bNK5
 wedMDTt5ueNCzPJLQd+KvVt/UV19HUwATFyNcYxjjdqGpjyb1AqzIb9H/78KBiNjcxUM0HZzvAc
 OgS7g4EgemToyBVoo+d0LuOfevGnawc=
X-Proofpoint-GUID: tSswbo6tjtv5wfmp1JtNItmRxvtV4Vi6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX78CeJhf3W+Ok
 12VcdCaUD4XuiKUkr61bWCfqstpbBqUloHTiaVjhXFFY3PlGDO6j3OMDumdv7SkokiR1VE8WpoO
 dAPlTWcbSCc8DBwGDdcxDMDEBU/C/GAeQp/YKcFnSkJDtmQJvzUzp8eR81hKk2+eErPoq/ww71k
 nAbUBRTYUdEXmiDC/ZI/Vvy+S5fdztGBKIcTpFOOoqxenrZ762N2PN89dmeyrfe6WqZWg4i3Ygu
 bH0SLh3lTTRD2AkYhj6a45XPaDJ7fRJVEZf1UD4iu7ItEIwp9Bk93BvQxAZp2PeHgq42sg1MFIM
 T1o+LGeZe3F+SfRqzELp6G+bLss9izvDnlYwGM33O8wKKlqT+gFolWabVIBsf66TJBeSTbrKaCT
 lKI/PSqx4YmtidMt7gjMlwqzf0oAqTmjtd5NJ7AsPFnUQIk4TgCrWKnbCoxCm60VoSbTQLjdFGA
 ZjSeHj2bwJhoUl+PVyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220034

The H.264 8x8 transform property is set for every H.264 encoder
session, but only the HFI 4xx packetization knows about it. On HFI 1xx
and 3xx setting it fails with -EINVAL, so venc_set_properties() fails
and H.264 encoding can't be started.

HFI 3xx firmware supports the property, pass it through. There is no
sign of HFI 1xx firmware supporting it, skip it there.

Fixes: bfee75f73c37 ("media: venus: venc: add support for V4L2_CID_MPEG_VIDEO_H264_8X8_TRANSFORM control")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/hfi_cmds.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/hfi_cmds.c b/drivers/media/platform/qcom/venus/hfi_cmds.c
index 3ae063094e3e..f70fb93c9cb6 100644
--- a/drivers/media/platform/qcom/venus/hfi_cmds.c
+++ b/drivers/media/platform/qcom/venus/hfi_cmds.c
@@ -1065,6 +1065,7 @@ static int pkt_session_set_property_1x(struct hfi_session_set_property_pkt *pkt,
 		break;
 	}
 	case HFI_PROPERTY_PARAM_VENC_HDR10_PQ_SEI:
+	case HFI_PROPERTY_PARAM_VENC_H264_TRANSFORM_8X8:
 		return -ENOTSUPP;
 
 	/* FOLLOWING PROPERTIES ARE NOT IMPLEMENTED IN CORE YET */
@@ -1174,6 +1175,13 @@ pkt_session_set_property_3xx(struct hfi_session_set_property_pkt *pkt,
 		pkt->shdr.hdr.size += sizeof(u32) + sizeof(*intra);
 		break;
 	}
+	case HFI_PROPERTY_PARAM_VENC_H264_TRANSFORM_8X8: {
+		struct hfi_h264_8x8_transform *in = pdata, *tm = prop_data;
+
+		tm->enable_type = in->enable_type;
+		pkt->shdr.hdr.size += sizeof(u32) + sizeof(*tm);
+		break;
+	}
 	case HFI_PROPERTY_PARAM_VDEC_CONTINUE_DATA_TRANSFER:
 		/* for 3xx fw version session_continue is used */
 		break;

-- 
2.47.3

