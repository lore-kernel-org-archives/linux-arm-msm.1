Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408711;
	b=klajREpbcWTRPwlvc6lt8Nn10v/yNUnL/h9w2sxZGlXuVlK7Rgvh3kv4Bs/DTvXaODWm
	 3LTgg3A5Wd83fqPJpQ1RnuabNaiM53npYMuFax0/frDwQgnWphZd/yT/NuSW2pRxJZi9e
	 cK0zVduBiBNP/6jWzSUc7RFpP6OaXSfgzCk9Hc5Lc1XKNTMZItEizlNQgNrGNCDcPhfu+
	 QMGpgHoklHBvwQ+rumJkl95piwG3ygZg7t4Gc1R+QkFqGDungl2f20dbCMHsfj7zMZ09E
	 h5O1IDFCm/evm3D/AT/e3DeeOY9ntgx3PZoHYw1YAGZdnYGazUS4r1/+0tnS7E+4HYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
	b=okb4xfAU8QHFdCjsl55aOxsj09Spw3u0w2MWLIOH7WPN814tD9wfvb6RyARm0rnaFnrO
	 9so+9byUPZ0h2gT4sbV9Lv2Tv51UHBpXalrh4YT05BmGfU1yVELtLVsBZkVrW9jhV+mWp
	 PxFkhjmKF3pIcRiEqT5cjvjP9s8uVllRGvRq7wpatHWcCpy05oXJaDwSkT3LagrqHnNun
	 t3IXEyjwvQfTQ1crVhasz746YrdfgMI/VWVSWfI5mnoQfXBwSjQ0OGUyo8UcMNafdFowA
	 LQ2YOaon8q0yGO6XoW8g1g9TZ4zhl3Ccx8f/6llkLoYgkfclu5Kn5rdpVx0502uXuDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ohdukjnw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fgklJ7jc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CD0606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 18:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33CD0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ohdukjnw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fgklJ7jc
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6aZS1716930
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 18:25:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=; b=OhdukjnwdTdehjiz
	yELHbwHygQzV/BwLPomqp7St1FpauG+YTlj468+fEr0aorPc0fyuu3tDZ6rCntXg
	kdIPzlyodGDx5sqWllmAXeVnnryM3mXQEuPReB43zWe7jVCi9D2QxznpO+wUWzKB
	2PxevDrcpqybh+h88pj5FN/8Vo/w+ctFBMdbOF0B4mWL/2J/+oHDAUaE2mb+D6ui
	RbUl8LH5QmnMwyKjBwonh3qzqFljY7+Dp9BdbVx93n/LFGN+m6FGifhl9PtOSjEt
	9RS3g7xKFrhPzN0xA+AGitR+OQBSAokwGCZkmtPDuEMR+f4qgv+9j2WjLCsflzsk
	ljkLtw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ptfg6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 18:25:10 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a759abf35so209099885a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 10:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408709; x=1797013509; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
        b=fgklJ7jcOSxEoYHGcRoe9I+9S7RBVG3XEY+/MCO6ocvJEs6bWzJC363TUS6MxLEZ6O
         NR90R8FMY/Z6KLBlKUZXNTska+yvO1ik4HQl+elfSRrCDb5oDp+r3YXVab6VX2D7ZN35
         a8SKxRwOoyWZaAPj/FMAwsABx34vfiSSjsM/qzvDF76Uor3L1khLkYqm7w+7TE7NpnZ8
         HjS/R1NybSBF6EKW7B422biTUofxqZvWOw8Hyt6bZAJvsKxzOGPED6qS8rxjA3GdQBud
         4MVuslq65CYzQ11gCSZo/8fdS9E8q88sJC/H339QamrT2e1afublNZPDBP2AfHz+foCo
         D9Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408709; x=1797013509;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35cOk2EQF2KFAJgW0kGBU6cjaEy+7yusYm5dQ3rW3qA=;
        b=zEWtV7wdOUoKLbCH3wrtR9pq49v4vmjzYXjZgfDzYyuKDgwn1zPRF7LasNqLtaNSlG
         1KNde0Bp47c2L5F+v4dEWrtToINaArRlvacTLtpOMDs1cTU59qJHJO4IBrFKpsYbgms2
         nnKQn1hLA2Yx7fOyXu1hdgnrGoinXRzDErhe2CEn0uX2WIL7SvG7uO7uxB2qkjP6hEMS
         L3aLStPEkh5KkILAYU7x3ItID7pDY4GDEHbZLO5TqICiOHMi87ewJDFkupsCsu+IfRNI
         VmtZwGAwPlHeU3nWNeB6mnnpfC3qTb3T7oQA9dmcVnWGyw+SOnsjJEfBsy7etlgjGn0A
         watg==
X-Forwarded-Encrypted: i=1; AL+hErG0N+oXKUHdn4pp3GxLu5Kk1eg6q7ohD1KV2ikObDbEmzszk31MIlRhrU8Et1ViE9EOxJRLfq3nnYOhgCuA@vger.kernel.org
X-Gm-Message-State: APuU4Z8q0qmgxz2AC6rqvQ3RCW2a6XBW8nLGGjxDOyOjz1vF099voz9g
	178+YSljAqJhYu3HC5yQsqs84GeMlrR9wGv+Tbmx8nR8gZ+m67d6rA2K6ECsA23J/Iqx7YZxaUT
	n2P0Htx9kWcKWq17h6xNwEuz6CP+fzZqbZKcJKmc+fZvLP79F62UIdmwFHhWroI++5nZl
X-Gm-Gg: AZFdTZc0b7ABxl97Qu4nrK/eZc74qr6hcfqzU+/XMe0NPXV1ycBaf891mkAXNfB4sJm
	Jfq6+e3MDHr6PXe39BFhq8djV+h4jhLZORlnY5XgN9r8J4xI3Skj4NqcEhajKz2S9gW/jhdMDPl
	dGs08SSKIuVXdpZ6m6eId54g6S35QqhhauxE0+I37lqpliZTQApwZCsu9lyJ7hNNd0bMcfwmRPz
	DrUmUdlvP0pBbSYBr+Ts21C2R9qr6jI9bxr/QV3FnlfJ6o9IMN6DkWqq6Nq6ZMNyj9YrxbmXQqo
	lae1K7j6b0knk8X3b7bVsV0cnMcFENHVeANuOSk0WSrq3BlLZwKvrPhucSHvPJALQ9SydMCQjJu
	oUw3oN27x8mysBdPMiFrLJ+vHF06daVUhx8DVPYufhL4ktTiySdt64IlE3/1ecgUsgz2xLtoAzS
	bxGMd79tJxb5umh/Drc+0T0vJ4P5LsgrNEAVv2Qnuo95J3gBK/EhujMY/BSK9ylw==
X-Received: by 2002:a05:620a:4452:b0:949:49f0:3adb with SMTP id af79cd13be357-94a82676751mr443241585a.3.1796408709295;
        Fri, 04 Dec 2026 10:25:09 -0800 (PST)
X-Received: by 2002:a05:620a:4452:b0:949:49f0:3adb with SMTP id af79cd13be357-94a82676751mr443237085a.3.1796408708797;
        Fri, 04 Dec 2026 10:25:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.25.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:45 +0200
Subject: [PATCH v2 04/13] media: iris: size QC08C buffers to fit
 field-coded pictures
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
Message-Id: <20261204-iris-vp8-v2-4-462f9b48d246@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3970;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EC0kaW6JE0iMzOclCl/BHr+BDyOyE8vGvXiUzZQGzYA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrEwVzrb5ikx6FLJjCr49Qr6V3I7sZ+v6dKxGmf
 ll86LhxBcuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxMFcwAKCRCLPIo+Aiko
 1SuZB/0SMZuKGCgGydn/zvzooKd1vBq9nDol2JAdcRh3D4OZAtMfguS3rC8bY4a5sxxW3Q/msq8
 I9GC3e8R4B6SXgx45lkVPZs+uZsgw+isxNva+U2qQW+VCelxSomnN7paDICT1/QsdrwpqH0ZgvH
 ubnRLR6VACPKVL2G3dwFoW0OKza/+I1L8W/mJgDF+yBXYtnO28NxLDEiyfslWT7GXua2//TLOSA
 /J/vf04yAEXDGT5UVJnPwu90nU+Z1mVmjwDrQ4+9KMBBT+2rSuJnGRQPOsUOih2Jk7mguT1qlfj
 KOVkSzphHxgK7OPrJkYecAFxyXD56dlOdGycP/BJ1cHMkgsI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX6FZFQHxeTWB1
 8Gdxhnhc9E/N60ILU5mq2KtkQBG+2zOPlxtBQAQ1kcFwMKxk+r3jahGax6Bwn/MbkjfZmaQpIXK
 lUxnO0el9OlVkvxuT473Y1Jb4zoMSLsIbWkzJ0qCH4N1j707HRUJuYnvqnrjN2Mi4XVFvaVO7rH
 KDqdPc/yDEOvQWjzdVBK47aw72JNH5RTOVIDRO/MS+P9OyrHP4LyblN0Qae8cBIYs3es0p1UToE
 rKPJo+ajTvLYDXYU1ZidKhMe5/A52heb07HgGRoq45J9ECwKuf8OPKcMqYzAT8/Ox7Q1TghMWIo
 dl9PqQrREa2UhnLEKWJqbDOb1tZoIpQ0ZHQKOq9XE93xa9Rm2ACSs2vN93CYKiyKwqr3G+aPU2l
 D785YA0OAbxsysYGCJibO5/pn40HRosqVA2tOUBgh6IB4QlQLTROFaUgzVR9gRXfRNAOA04KILk
 EJfWxUrOdNvMLijMpAQ==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b130586 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=_FsbzGpxyOgX6G1SCo4A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX58upYLjwe3yq
 ujdYE6d13S9J/tklRcloKBtqs0J4nqr7yY2iC6TEcqj6FTdKkCKl2JclCE3zQUf1F/IhZ7Ii5gI
 bOvKclvNDFA8TwfWpXn9DeNwkDYReIc=
X-Proofpoint-ORIG-GUID: ckG2Z7PFqMW2_YY4AM6TVV1oSrfLuiqm
X-Proofpoint-GUID: ckG2Z7PFqMW2_YY4AM6TVV1oSrfLuiqm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040073

Decoding interlaced content faults in the IOMMU: the firmware writes past
the end of a reconstruction (DPB) buffer. iris_yuv_buffer_size_qc08c()
lays a UBWC NV12 buffer out as one frame, but for field pictures the
hardware stores the two fields separately, each with its planes and
metadata aligned on its own, which takes more space at most sizes.

Size the buffer as the downstream driver does for both directions: up to
1920x1088, take the larger two-field layout, otherwise one frame.

Fixes: cfd71b14b0d6 ("media: iris: Add support for QC08C format for decoder")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 53 +++++++++++++++++---------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..b5588fd8997e 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -228,40 +228,55 @@ static u32 iris_yuv_buffer_size_p010(struct iris_inst *inst)
  *
  * Note: All the alignments are hardware requirements.
  */
-static u32 iris_yuv_buffer_size_qc08c(struct iris_inst *inst)
+static u32 iris_yuv_planes_size_qc08c(u32 width, u32 height)
 {
 	u32 y_plane, uv_plane, y_stride, uv_stride;
 	u32 uv_meta_stride, uv_meta_plane;
 	u32 y_meta_stride, y_meta_plane;
-	struct v4l2_format *f = NULL;
+	u32 uv_height = DIV_ROUND_UP(height, 2);
 
-	if (inst->domain == DECODER)
-		f = inst->fmt_dst;
-	else
-		f = inst->fmt_src;
-
-	y_meta_stride = ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.width, META_STRIDE_ALIGNED >> 1),
+	y_meta_stride = ALIGN(DIV_ROUND_UP(width, META_STRIDE_ALIGNED >> 1),
 			      META_STRIDE_ALIGNED);
-	y_meta_plane = y_meta_stride * ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.height,
-							  META_SCANLINE_ALIGNED >> 1),
+	y_meta_plane = y_meta_stride * ALIGN(DIV_ROUND_UP(height, META_SCANLINE_ALIGNED >> 1),
 					     META_SCANLINE_ALIGNED);
 	y_meta_plane = ALIGN(y_meta_plane, PIXELS_4K);
 
-	y_stride = ALIGN(f->fmt.pix_mp.width, Y_STRIDE_ALIGN);
-	y_plane = ALIGN(y_stride * ALIGN(f->fmt.pix_mp.height, Y_SCANLINE_ALIGN), PIXELS_4K);
+	y_stride = ALIGN(width, Y_STRIDE_ALIGN);
+	y_plane = ALIGN(y_stride * ALIGN(height, Y_SCANLINE_ALIGN), PIXELS_4K);
 
-	uv_meta_stride = ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.width / 2, META_STRIDE_ALIGNED >> 2),
+	uv_meta_stride = ALIGN(DIV_ROUND_UP(width / 2, META_STRIDE_ALIGNED >> 2),
 			       META_STRIDE_ALIGNED);
-	uv_meta_plane = uv_meta_stride * ALIGN(DIV_ROUND_UP(f->fmt.pix_mp.height / 2,
-							    META_SCANLINE_ALIGNED >> 1),
+	uv_meta_plane = uv_meta_stride * ALIGN(DIV_ROUND_UP(uv_height, META_SCANLINE_ALIGNED >> 1),
 					       META_SCANLINE_ALIGNED);
 	uv_meta_plane = ALIGN(uv_meta_plane, PIXELS_4K);
 
-	uv_stride = ALIGN(f->fmt.pix_mp.width, UV_STRIDE_ALIGN);
-	uv_plane = ALIGN(uv_stride * ALIGN(f->fmt.pix_mp.height / 2, UV_SCANLINE_ALIGN_QC08C),
-			 PIXELS_4K);
+	uv_stride = ALIGN(width, UV_STRIDE_ALIGN);
+	uv_plane = ALIGN(uv_stride * ALIGN(uv_height, UV_SCANLINE_ALIGN_QC08C), PIXELS_4K);
 
-	return ALIGN(y_meta_plane + y_plane + uv_meta_plane + uv_plane, PIXELS_4K);
+	return y_meta_plane + y_plane + uv_meta_plane + uv_plane;
+}
+
+static u32 iris_yuv_buffer_size_qc08c(struct iris_inst *inst)
+{
+	struct v4l2_format *f;
+	u32 width, height;
+
+	if (inst->domain == DECODER)
+		f = inst->fmt_dst;
+	else
+		f = inst->fmt_src;
+
+	width = f->fmt.pix_mp.width;
+	height = f->fmt.pix_mp.height;
+
+	/*
+	 * Up to 1080p the buffer must also fit two separately aligned fields,
+	 * which is larger than one frame.
+	 */
+	if (width <= 1920 && height <= 1920 && width * height <= 1920 * 1088)
+		return 2 * iris_yuv_planes_size_qc08c(width, DIV_ROUND_UP(height, 2));
+
+	return iris_yuv_planes_size_qc08c(width, height);
 }
 
 /*

-- 
2.47.3

