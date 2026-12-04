Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408735;
	b=ft/uvm20RRybHCaCsK7EnLs6h7vZpE0DFWT2SODN3NLrqdr315cms0VTv5P1jhnO07K0
	 knF1ZQBuQtKNwp+zo9H+YtvnyEiix1LSqmoIJ2pXMM3axXRYFstyhovKiAdWzgiD2dsMW
	 /3qUjnIT4fX7FBzxkGewzUT0gbyuGzspAottOnInIjMbJS2gs55GqH3aK1WJ49k6gCptZ
	 +qjkOUFol7u6RQ1+WSDAkeSCRPcZF59yMuqg2PdG2TC51gUdPVbBYqRJ9SmCyKnzyDR+X
	 ZslPhuhN+9Vp0l5GVTeeXzvxlYYZet7yFt0BNGMLnv7eAX7QNo5PmNexYcszUJVq4Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408735;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BJkNk+CeOPQHejpTjr2a6CO4nQbndilU64x+esBPrz8=;
	b=lb6S29Gfu5+fgPBTnWJf/Mis1rxbFSGVsJ2T2ZSffhYErmIZQuUHacnn+WzrLlInA/wy
	 aSnXQs/97x7ITcmweQ7PVyws/R66fPSWKXghr2tt8VlfO+0+9VrEXfSpQUeTxLAj//jyV
	 6F+ZDMCCIzjRWGUCJtg5CYgUOzvvFXQ5/WMGbrEfcMCvlwCVGBAe1t2D5GYZEzlNAxGSr
	 KhsJszByspq17Sr5RuYXy4UPeXMYo27/KSRS6nCNa7rdD578T5yxdpX4+XvuaWwZzzlIS
	 jHpq/VCKERkGoBSYZlb+1cLJfFSu1GXKRCeU2Rd1cCpR4r0W97DncBsgNcFGG0D8TOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFcaDSK4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gQznlQ3C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191F2606A6A4
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 18:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 191F2606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFcaDSK4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gQznlQ3C
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6dXF3346665
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 18:25:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BJkNk+CeOPQHejpTjr2a6CO4nQbndilU64x+esBPrz8=; b=RFcaDSK4bJsx0JpM
	gdjWJ1W17tPEY6qA/jgcp2jZ2Hg99krBOlZwgt1V9mzSvwkauOBw44+XwnT1AR8c
	JADe2NDT8T2wfAKVWjc15lSQCogb9a4ZzwySPOYNN/hHDC+9G2KEE/7bb8gonDQy
	pM2EThZhJIUY4kJkqprlkNezD0s/LEhlt7K+KVFtlS8XeQMzucrTVXFykKknkIB9
	M36lNBIU37RULIe4DsVxBXOsyocltYCoCe67kWAzHbiP40Zi4+dNwmVKYyDn7Hrd
	SJtGb7BRizY2FtdB3lJlj1O1cen5i2otDi6AsZ9HmamrSA0mc0B4OVhXX78OI8jT
	SBVnQA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xtg0b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 18:25:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2005ce21so213201285a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 10:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408733; x=1797013533; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJkNk+CeOPQHejpTjr2a6CO4nQbndilU64x+esBPrz8=;
        b=gQznlQ3ChP3y5JSC9Z3z3iAdL7ykqZXZk8ZiM3IoQY2OYof4xW3r2kwuK79k50KhVG
         PE+tVDiQiUR5J46oseR+yi9DMQ+JOBv9mY+7Sig2nLBJRcDhtPNGK/FE3KSC1EldZQuP
         rdDC+j3pmQhTvxGvwguqGE4rBim4R2jvGqJysKB69Ubzn5khBVyYV2ZVA00mLPGc8NXq
         +Om46k8tjyas9RtgVoGXVolZFMeBvgMm7yDIBzDstqFXjB4dAW6M50AITU5SyXPbBnwA
         9vvqegpiOIDinwDKdO6WGxTG9J2sWus8+WUeqqL1yGYoSFJi6osls8JTW8vRJ5tNyqSm
         R/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408733; x=1797013533;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BJkNk+CeOPQHejpTjr2a6CO4nQbndilU64x+esBPrz8=;
        b=dcJWlSdjY4ZIEYbg390AM1Tn3KFeh8lW+h3KF2zj6/zjwd91VmRV4zDCrLm7cRoSSF
         BXhZNYg0hyRzaW5jKMfUplLBeodp2XkkcFzwDg0QoETsKeBIGu0QQJw6FgoHXfBpk1SV
         5//2QyCGL7o2K2jUaoSA8rj99mkVkAUh9f+oW8fj1dAhXEE5NHUCxeaatv2WoZ/SY3w4
         7a9T4kzQzSNx98Yf2484FsKNdee/lyle4+MRtF6EiOLyuFZxdrnq8FrgnANLoFM6+eQ/
         DGT9bD5ceRdKvS4CAVereIP+YQLxFG6BVERRjIK97fLma+FNpjJ5Qdj+pc48ykz1FefD
         J1DA==
X-Forwarded-Encrypted: i=1; AL+hErFAE1jJIunar2J4uKpBwwEiF5OFUS6Atsc46KAHPiv3NtTMgji8CRbekGTmCndRu3GPd0tlC4hNUfEFEyVJ@vger.kernel.org
X-Gm-Message-State: APuU4Z9DggS4c7CsLxmSuT8Lf07/tcTLsdDPKc4gpgqTRzTOy34y748Q
	t9dEtF+cgD0OVNd+hQla6ATJb4r41/ViR7qLQhS72SOImVujyMcUS7QVLQRZ9y/6XX4+CJe5ZFW
	YtLBgu4FgcaVilTu62bxuxSVqV7bJOq/xo0SU4hUpje/nc8lZYZ7o+LnI8gbm4aIj2dp9
X-Gm-Gg: AZFdTZd8mTwsIn5duccCh2wzqJ1xRki6PE51EmS8WEioinOQLN8Gd1Jadxb9AB/PLdK
	oulPtP2d8zDP1WKQu87QfktqnwqSSAq3L55GFQTgu1ew5yI8AbwE4kcfyljxtl7nb8l/VvtnPuK
	9q0LPvRnc1VoUMiOQI0gL5ANvtiSVURaBwFM6lpWilzaKKbn1urtDoQe45fdsjsv/KJ+gHQGSN0
	7J1vTkf2wTbujXo3vZ04ag9StUroic76C4V35KeUjhz4IlkYuAzxroyram9IAyBlqEosFttx5wJ
	KKzQgHFZMkWcoyQfP8kBYjqJefD5onry2jh87oq4gjiTK47IcLgvYf4mLJ3bnV5Uo39aSjd/6ie
	RXTEbx2RNimLCufcXoJNzPxRfuRC2Ohp3I1yJ2PL/j38JjYBIUeCbSapTRi9C+IeQ95+Dk/MVZ+
	SDYcWfaf3jMkjv7u+9m5ml+uUC7hhq8sgYVYlVH914vh3eD9qMFFBtNS8VeQYcgQ==
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id af79cd13be357-94a82e05a38mr439779685a.69.1796408733387;
        Fri, 04 Dec 2026 10:25:33 -0800 (PST)
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id af79cd13be357-94a82e05a38mr439774885a.69.1796408732899;
        Fri, 04 Dec 2026 10:25:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.25.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:53 +0200
Subject: [PATCH v2 12/13] media: iris: accept gen1 encoder output at a
 non-zero offset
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
Message-Id: <20261204-iris-vp8-v2-12-462f9b48d246@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2202;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+mC8ahDXFKASKEOMd7s3IK27cECDrZtweron2k7rf/4=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Ywa0UW6+2d7WuiDY6l9fFmfSxn11qQli7nqWgqrvjvi
 7yuf0cnozELAyMXg6yYIotPQcvUmE3JYR92TK2HGcTKBDKFgYtTACYizsL+P/OsWJTvhQoX/uAz
 n3pKNmxkNlUIn+/5rr71g8NtnYueAmGmyzYZvKwIiHd2Pu2da28w6VLgdxYVl7lGphb9ju69s09
 7PHHrXi66qDH+vtnavqrNt66lTBXTD18nzfuWwS+ZQcbvbMihoMw6g7XKj+7HM3GK+mjV6pkFKT
 79e3Xxuj9HD51I9Zk0M8V3xaqg1Sk/FGU7fDa+/3f+gP6i2vVfNuYLZLgxir5hust6ubnbxmHa2
 wPhfb+MVf7OubZ50+El+nkajnNqbFazMmxwXfy9+6Zj8lqjZ80CZWG7vzzwf5LU9DA+0zIkiXfp
 5WUhJ/g37iqSKgozyL9ntPSXYb3l6/sT+0RyFJ68apUHAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b13059e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=e7PZ_4QYzmzr5TRrTYwA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: IQCAEi5ZiWLOrq4t1omAd8cm1GHYHgfT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX+KUtqgVjGv6m
 DO4+3Ew3npRZcV3HFG/X51PiKcNqKPdweb0x3vieBuRyva19jNKDOhbHVBSvRyo8qRU9hsKkT8/
 oJxm++uT7X99qa9sCAHVyhpD3BFWvvL0XhQcvn1AyKIAvxJ/gmf9NhtvKiox/LXhHqsotynnhal
 7EoK/yn0+5vKtxPhiO3CuHo56eD7w4KS7tjTdeiwThnuUsAkTGY2QKdEdZuKw8tXwsLtyYWg7qX
 pU02bu2WvLuMo9IQ7GgG+tDnjUdXReoi7wjDLoQkMkFbFgI/+jUSwtlCMGM1fAMDgA8DqekQTYL
 X0HT+xbB/kEbphjiVI+deKXY8tWbqEndV0G3zlJ2i41cjdTzd0/6sbbbmENNukK1+vL35S7clND
 ehuCcV8PTRvRDf6mcZIpetS0w+ueUX0SPqQR6mVABRxGCkbTHZape5ux9VxA1yQjH0NEqee7lU4
 7Bf0JZoDmXVkMxwmwvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX8YoY8vwfiLBu
 d21kabuyduvmcmFSJFXggI66YgNWbeLKg1gpOPkeRSv+ylQBNMDvD/nKdJTzKfzppvk4zTkFYUk
 ZgQe3JEUXtMLhw6u/YZ7/1DM5IQ5d/M=
X-Proofpoint-GUID: IQCAEi5ZiWLOrq4t1omAd8cm1GHYHgfT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040073

FILL_BUFFER_DONE handling looks an encoder output buffer up by its tag
and by the offset it was queued with, which is always zero, and reports
the payload from the start of the buffer. Firmware that returns the
bitstream at a non-zero offset, as the Gen1 firmware does for VP8, has
every frame dropped with "error in ftb done", and the leading bytes would
be reported as payload even if the buffer were found.

Match encoder output buffers by tag alone and report the offset through
the plane's data_offset, with bytesused covering it as V4L2 requires.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c            | 3 ++-
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index b5588fd8997e..da8f3bd37f76 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -920,7 +920,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 	}
 
 	if (V4L2_TYPE_IS_CAPTURE(type)) {
-		vb2_set_plane_payload(vb2, 0, buf->data_size);
+		vb2->planes[0].data_offset = buf->data_offset;
+		vb2_set_plane_payload(vb2, 0, buf->data_offset + buf->data_size);
 		vbuf->sequence = inst->sequence_cap++;
 		iris_get_ts_metadata(inst, buf->timestamp, vbuf);
 	} else {
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 8de6d86e7c66..4d4bd5fa92d0 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -533,8 +533,8 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 			if (!(buf->attr & BUF_ATTR_QUEUED))
 				continue;
 
-			found = (buf->index == output_tag &&
-				 buf->data_offset == offset);
+			found = buf->index == output_tag &&
+				(inst->domain == ENCODER || buf->data_offset == offset);
 
 			if (found)
 				break;

-- 
2.47.3

