Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342156;
	b=nXCxM/iWMSWSGFf1+Tsiyqp5oUfy956CabuDr3QlL6UnIeeZB5pMJiFmNC2pf4KCBSTn
	 9e7YYsY2WK9HMl9Hk1R0iVYAJeRI3zgrkERoxvhy3im8IRvER8ZWwiYYXQYuvtzVUyEcH
	 XrjYhg20VDaIbFn3mEpTfzeoiIE7Sn8lIZ9b2N0tC/BYJrl6W+0yGV9MgRuXa5Vr6uYNb
	 qqeoKIIqblYWu0Aki1kT33K0LubEfzOfRdEaEVTYOZVPTZ5HRHJPHR3FHv6ZthdYx9E36
	 OwW/7o6+6ZTL9FQRv99DZSfDYsFK4aUedemhBKeftcWAoXYn2WgyPTD48NDkY2NOrDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
	b=Mz9loJ77wGpMvGBn7Wth71yZ5zDPZqi95IF6xqw1Yc5KV+Y7oSnRWvYu0Sk4Ad6lzk2y
	 vZEJPZ5MP45LDBJ7HqS6CjWkmPegCJittJuv+6gjZuF1yJl4yMqLz/q6eRXZEcMClhmvj
	 FYCaMSq39oDjwo07xT34qFcUbX3n6Vf4W9oQeLAEdmjkW9jD/s8Gi3mvCBk4ZoK0O68ry
	 2t1gTWlrOB8xRV8IdHi7Vn4sA13gvRXNcDcIrfVlvYINNsdrssbXyoMmTMCXY2HtwvvN/
	 r3Pf1YPrSm120GE7XciN8Y/Wqq3aK9kcwp2sqmKTFnFBLclI3ns0pJZzj0YMr2U0ZIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCWKBcWB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ed5lNDcC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2110606A686
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 23:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2110606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCWKBcWB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ed5lNDcC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6BMc605230
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 23:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=; b=kCWKBcWBcwZ1CCFV
	Y7WqVv5ea3WcWNFwyhOEjWdubVPxbJkIpEjQHya+cah169qKKFDA1wDL8O77PQ+I
	l7FGH8DZLeQUzJoS0vDjRmFy/uO/vSGL2O+bzt8u7TmkbiyGVKwbdpkKnj51iOO4
	zVnduPOE+xFHjjSRRVROcuBKmJWJR5YOXXAxtCtjzSyT1+5BNJxmCTln5IYPgI9G
	pMmbFRCmK3mNGdsUu/NzrGlmGDkAYlYDsarxEqlMgyIqvl4Fc6n77aYIpsmO0wMp
	jpVQEPq2HukwoT5ZW1A3pyTBlQ5IGu4+ZvNvJMi0g1bgSetlgcBKPoFzTfUHhCfz
	oBHl6g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20gnwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:55:54 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38745a7c44cso44505eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 15:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796342154; x=1796946954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
        b=ed5lNDcCv7pO8BKN+Q22AWGZCmkO6xTbE4UAj5h6ePqV1w4y2cmFfbU0vvp6Hho1m/
         Wx8rbPkQEyiVZOr43PaOBjEc85qHbme5CY4VqU/Xs/N0bImI24MGjVzmIAa7Npd8kSbG
         2f3vTDm8uP+3o423YB4inzf6MXiloLRuDCi7UTO3nKo7Ww0sMCH7cZ2x7Sh+QkCLRmO0
         ooTobSEX4VTvdgUqjvrdAazQp04OJRgRr7EugwUMAJZvFEVivgff+TdrEzfbB1upz89G
         G2Et+hWD0WIaNpfvvE6Zc+qDWbgG4cScL+wJ0uyi6RrvTQJ8m4sZB532G2X7yYqaRlC2
         W9oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342154; x=1796946954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
        b=f5Duty6QAZMeloAYYh2nDFE32YVttwg0TPVTLkyBDHuWC6O8THwO6ZB87pMV+s9h2f
         nCGn49zk3shw5FMMyjbTXqRqjr3cgLk5rhLZR4I2hUCBjH7GRhza/QI4KqhvqTNTnWF3
         tLBezURwx5BkHn1QBf8JBIKmsl0OewnL63ndy0pNxConQm3YNojy/pDtqfyfBsfMFLIK
         2ETJvUa4cOPkmgptZRhmbmOqAtv7NRyzlTPo+jTIHvnpBH4QidbOwzcbSg6pmXIRh4d7
         t4fecECj3oXdge5h8OK3UndSVfCTpihBzokVLH8iohoIU1X871k4MrApQ2YTicRVBJZv
         LB0A==
X-Forwarded-Encrypted: i=1; AL+hErEAm1MOnyO3PA+wDgKtuBlge/8hRriWtx7v85FbAibA729BgQWwh3N476NDiTtNODEVjnAhsvEk0oE9uKmN@vger.kernel.org
X-Gm-Message-State: APuU4Z+WRwTXOhTkqU4iypfqVom4FCW3Ad6qDcpHWz+UX2+xjpuj6yeW
	HJX5L+JErqVmoB/R1RuTBbd+tIeRpi0xGYTylulSVKmF8uTyxj4/kDjF4dC1gYv4aBYMOqOuUWI
	iEmfIwhu9aI7LpPIl57dgVEkfCz8aZhAdJt9Wk3+hmalZ186TBsaDSaiXaRUvwhzisS7+
X-Gm-Gg: AZFdTZdaa+NLJ/Eywack1FxMX6u+koOkrducPANZlGqJ0V8bUQ6v3+ZQoz7Cz5qTCF/
	eIwSPUruJhEQ2RcxHcWm/fJYp6tE2qL3J0HFIY/B8bCWoEqvlXvzEZcfFdspyOgETyjZrCA4yhE
	r/M7+APoYat+y3SW+ObQNJB2IrhuH7JqykXCTK59fi5iTsxMx9kPLEeVOV3awM6VOXeXV2/aeDe
	GG2TaDxx/K8pZmAM3+rHXXe8AsrKxKvTcPncBuGKEppWZE1393QCNT8dAdGdzjYITT/Seo0z1uu
	EwSMJQv1op5O03LoG59ew2XB4dZBCyZcjgeL2j1ob1ktDNewDuogQwlAYujFjU6AMVRB1um6Xuq
	FSPuGGc0T5ou0Z30g/MV5FXxjP+er7I89Us5pZSejlYrvQAlKVSvy6LG1BZEVPOVh2KKPF6AInL
	ZiVJNwb3M+SOVyUTFcpN/dqKnY/HBBwn5r
X-Received: by 2002:a05:7301:d80d:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-387520a10e0mr544636eec.1.1796342153414;
        Thu, 03 Dec 2026 15:55:53 -0800 (PST)
X-Received: by 2002:a05:7301:d80d:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-387520a10e0mr544591eec.1.1796342152597;
        Thu, 03 Dec 2026 15:55:52 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm1141237eec.4.2026.12.03.15.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:55:52 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:55:45 -0800
Subject: [PATCH v13 2/6] media: uapi: Introduce new control for video
 encoder ROI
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
Message-Id: <20261203-enc_roi_enable-v13-2-d10229418161@oss.qualcomm.com>
References: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
In-Reply-To: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796342148; l=5949;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=sv026//BjLrrFT/a9FBRofcr2RzwFWoIJXG9YvN4haE=;
 b=v57Plk0q+TkBisAPu3jn6HG3fgLsEq5WM/73rS8ZXKbMFdhlKeyZEaUpu1TXGCk22WrJxNEqf
 YafDBL+d1HNCRTDDeKGsYEiHURr6NBBoejD6TnBD1ZsgKI7EJUPBM9K
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=KfpHIgYD c=1 sm=1 tr=0 ts=6b12018a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Ap6q5WERqFDIfUOaLDQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: RCQd0ip6ExZ6cRmt42xoMkG2f3XYlt2X
X-Proofpoint-GUID: RCQd0ip6ExZ6cRmt42xoMkG2f3XYlt2X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX6Y0wHf+4HXWn
 4ApOfIDEWi4hir2L4jJCxTJqiklSqOIzuF3EwmaGLaYN34EzWVJD1bOZpGTY2mcHt64VZrSoONy
 wh/eIy3uWjNxAoE+bZoB8wjAsc/P3gE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX4vW2Bfpc97OK
 lMxOUef1x7Rz/xwzzFI5rlW91/i8Gz9ajlAoHUSM9QhMYezpKpu59Duk4HCC19fBEVOVrIiL6xE
 H8iHWIOuYGjBKxN1ltXJjo+cPCSTieKpRZZ4D5l+iqaTeml20w9C9nXw8nrBQy7S+mLEvEnuuXk
 kVgIs396ftLQcivp0Jg3Er44bk+8hYMCpVr4QLnNnfBYUhrNYwdfpdAQkrxtfLHnsD+mn6trowH
 fzA/QqhcFNS+oWl1ocEXZ/SHYJrq95VqcwzZi+kWVBHYfptM9SkHU5xXzLJvW1FPlVfDPliMghE
 A7DG/de4NN+uOheFRrA5VKGJCLa2WN6KrvOHdZIljfLVgF4OgcuXyTZ9WLzcewqGfXOpex8eywQ
 /6STaey4TE3wRDxwIBRS1PW1R7ac8bwnc8IiaVwJw2mdi4gEZrrOynlBz8EuAjO45XasC8W+fMk
 jJaHZUKEv8Ald3rIZVg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 bulkscore=0 suspectscore=0 adultscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030095

Add array control, V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP for
video encoder Region of Interest to allow applications to specify
different quality levels for specific regions in video frames. Define
V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE to retrieve supported MB size based on
codec from the hardware encoder and set the corresponding ROI MB delta_qp
map that adjusts quantization relative to the frame QP's base value.

This enables use cases like prioritizing quality for faces in video
conferencing or important objects in surveillance footage while reducing
bitrate for less critical areas.

Reviewed-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 .../userspace-api/media/v4l/ext-ctrls-codec.rst    | 27 ++++++++++++++++++++++
 drivers/media/v4l2-core/v4l2-ctrls-core.c          |  3 +++
 drivers/media/v4l2-core/v4l2-ctrls-defs.c          | 10 ++++++++
 include/uapi/linux/v4l2-controls.h                 |  2 ++
 4 files changed, 42 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/ext-ctrls-codec.rst b/Documentation/userspace-api/media/v4l/ext-ctrls-codec.rst
index ab865a1a6ba929f1725ce2ab0fd3aeee4a69329a..28a47ca7b14397d3b7358c6a105f13092c6770f7 100644
--- a/Documentation/userspace-api/media/v4l/ext-ctrls-codec.rst
+++ b/Documentation/userspace-api/media/v4l/ext-ctrls-codec.rst
@@ -1674,6 +1674,33 @@ enum v4l2_mpeg_video_h264_hierarchical_coding_type -
     Codecs need to always use the specified range, rather then a HW custom range.
     Applicable to encoders
 
+``V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP (__s8 array)``
+    This control is a dynamically sized 1-dimensional array,
+    V4L2_CTRL_FLAG_DYNAMIC_ARRAY flag must be set when using it.
+    This array control is used to set ROI MB map delta_Qp for the whole frame.
+    The frame is divided into a grid of MB Size by MB Size pixels (MB Size is
+    obtained from querying ``V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE``). Each block
+    is configured with delta_Qp in raster order. The valid range for delta_Qp
+    is encoder dependent. Driver can ignore the control if it is not set
+    along with the current frame.
+    Applicable to encoders.
+
+``V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE`` (integer)
+    A read-only control that reports the MB Size used for the ROI delta_QP map.
+    The supported MB Size depends on the encoder codec.
+    Only square MBs are supported. The value returned represents the
+    width and height of each block in pixels. The ROI delta_QP map provided
+    through the ROI control must use the MB Size reported by this control.
+    The number of entries in the ROI delta_QP array is determined by the
+    frame resolution and the reported MB Size. If frame_width or frame_height
+    is not MB Size aligned, they must be ceiled using ceil(frame_width/MB Size)
+    ceil(frame_height/MB Size) for calculating the array size.
+    For example, for a QCIF frame if reported MB Size is 16,
+    the delta_QP array must contain 99 entries, ceil(176/16) * ceil(144/16) = 99.
+    For frame resolutions that are not aligned to the MB size, for example
+    1920x1080, if the reported MB size is 32, the delta_qp array
+    must contain ceil(1920/32) * ceil(1080/32) = 2040 entries.
+
 .. raw:: latex
 
     \normalsize
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-core.c b/drivers/media/v4l2-core/v4l2-ctrls-core.c
index a34eb2a21abafe7b0f1e9509939edb9fbedf8030..7eeea60aeab174b89a621dd46375b5d6914dfaac 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-core.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-core.c
@@ -1442,6 +1442,9 @@ static int std_validate_compound(const struct v4l2_ctrl *ctrl, u32 idx,
 			return -EINVAL;
 		break;
 
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP:
+		break;
+
 	default:
 		return -EINVAL;
 	}
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-defs.c b/drivers/media/v4l2-core/v4l2-ctrls-defs.c
index e062f2088490470c42d6c579ff7675be454a29b0..8f895060799ea13443143edd398dfb97f4ba0085 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-defs.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-defs.c
@@ -974,6 +974,8 @@ const char *v4l2_ctrl_get_name(u32 id)
 	case V4L2_CID_MPEG_VIDEO_AVERAGE_QP:			return "Average QP Value";
 	case V4L2_CID_FWHT_I_FRAME_QP:				return "FWHT I-Frame QP Value";
 	case V4L2_CID_FWHT_P_FRAME_QP:				return "FWHT P-Frame QP Value";
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP:		return "Encoder ROI MB Delta QP";
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE:			return "Encoder ROI MB Size";
 
 	/* VPX controls */
 	case V4L2_CID_MPEG_VIDEO_VPX_NUM_PARTITIONS:		return "VPX Number of Partitions";
@@ -1622,6 +1624,14 @@ void v4l2_ctrl_fill(u32 id, const char **name, enum v4l2_ctrl_type *type,
 	case V4L2_CID_COLORIMETRY_HDR10_MASTERING_DISPLAY:
 		*type = V4L2_CTRL_TYPE_HDR10_MASTERING_DISPLAY;
 		break;
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP:
+		*type = V4L2_CTRL_TYPE_S8;
+		*flags |= V4L2_CTRL_FLAG_DYNAMIC_ARRAY;
+		break;
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE:
+		*type = V4L2_CTRL_TYPE_U8;
+		*flags |= V4L2_CTRL_FLAG_READ_ONLY;
+		break;
 	default:
 		*type = V4L2_CTRL_TYPE_INTEGER;
 		break;
diff --git a/include/uapi/linux/v4l2-controls.h b/include/uapi/linux/v4l2-controls.h
index d17e41d51d2ec1ccb9e8ceb3ccc89ebc4381a4cd..be484156ed35a19229be23ad24fd224cb5a8a0cc 100644
--- a/include/uapi/linux/v4l2-controls.h
+++ b/include/uapi/linux/v4l2-controls.h
@@ -941,6 +941,8 @@ enum v4l2_mpeg_video_av1_level {
 };
 
 #define V4L2_CID_MPEG_VIDEO_AVERAGE_QP  (V4L2_CID_CODEC_BASE + 657)
+#define V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP  (V4L2_CID_CODEC_BASE + 658)
+#define V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE  (V4L2_CID_CODEC_BASE + 659)
 
 /*  MPEG-class control IDs specific to the CX2341x driver as defined by V4L2 */
 #define V4L2_CID_CODEC_CX2341X_BASE				(V4L2_CTRL_CLASS_CODEC | 0x1000)

-- 
2.34.1

