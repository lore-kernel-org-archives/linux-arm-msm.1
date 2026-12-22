Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946913;
	b=GbriLXFjtN6PSLBNDElBRd5DCR0yXFhEKDJ19WodnB7jdAhBHG04HY+s4k3jI++CDSsl
	 YzXuNnD3pc+nGCYyPCAULqxdcz9/Zm9sKSKrGxIR2CSHGGYG0k2EL3O0XMQ486NS9fq7e
	 wiAo5R31wMtAZth3xenYkOjX9TWgqAM9fU+0k/ulZV0JSccfkwZNL7+c/Os1O+fRNXL51
	 6GFGlMJszQVuYRzv0pAKwd0BFyqZSzK8OwWayZjtO30SpgjOgqDmwiujApvGRkOFDKHNP
	 2IhwvpCnBT/jDeK08mOzD1hBM4RghzZwPt3q5YPdNRW/bNRyj3zNd8Uj0RrZ9peIKpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7x/OSg4UUA4SUPt+m85K6ksHrgOM5PKCi+3oqTRdZug=;
	b=gDpNQKd/Vs8fRV/v4xS3IgjOFyXgQbw3RfGXcExYsidYb741L5EUaNilbNmOqKPoIJY4
	 ujoeoNVxoW86cZebyihsmvEqbiX/KuWj5gbfZlqW8A2i3YL8/9/AUi2lR5MP6D3l+mTF+
	 sf8cAVmkiV3gafXbK14V6ZB182QXMGgEJD+pHqLWcElXKAb9hmhHbamRt3wxY1WT8zpO6
	 kEjCYCv7K6BZzSMgQJ6rsdRxETo9c15qZBmaB59FcI56lj5ro3R71Xav1BxuJjSVWi4IX
	 LkvtrhgGyezpVsBdQpFs/f9Z3sdQ1+uo6Y9Za2GUMUPh1LN7vJXCszLyUvPmE5vqOHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=polMP2wy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TQMMfz3Q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B7C606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 13:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8B7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=polMP2wy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TQMMfz3Q
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXir73379469
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 13:41:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=7x/OSg4UUA4SUPt+m85K6k
	sHrgOM5PKCi+3oqTRdZug=; b=polMP2wyYyk/iQux/tKsxR/+eWj3YwmRrIdzUA
	QNawuvzCVHRAPK4oBxKZj1EqzPp99sTLs/iGu604ohI/IOjceuIcW81zSoxynnB4
	eBb/AZlCelUlnUrkoWpBUZjOocNt35Dwp1PkscG+6BZT71fRxzQE6ilMY4I19WUy
	R+tZ1Cg297ipX6IyHYNNdvwVjF5WSIWhMQ1vm5tRxmQWfcDNT1CD29pN4Ke5rmwP
	XBhcrDdX66osagfAHVcM+G0Qy+FCZKHDarjYjtdDjqzcEBfQyaDn0OcWEcEJYJDr
	6bD2Uy4GoWMcL7a8/80pouv97Ib3nwNeaQ4T7iYhmySj+6gQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6k492-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 13:41:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37beso181840585a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 05:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797946911; x=1798551711; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7x/OSg4UUA4SUPt+m85K6ksHrgOM5PKCi+3oqTRdZug=;
        b=TQMMfz3QM8YxVe/NKIH+IHWtgApUyph4tRqA0UWtTiFDhcT3jJNKqFL27np1AHoEzI
         EzZ17LyT28lwWpH85e5OJkmqLEkghU9QMTdnddLw5JHHjh4/Kgxjpa42XrIxUOcOJriv
         9t3/yUO4FFxIYAogPhiRmXoWRHMl71muFxZY4bgQPyn+tTM1CJLLkJLcWjqRzE3rvImK
         xks5A87EPwOXiZBdY85H6UMeVtVBokr7LulS3DUMCual81lceSSrxtYLrrNqPYY5jzBE
         9Qp7BUwcioWzLD6HEzt0fKKIdo8dpsekE6nKgSUwEpSKaoqYHPMKpAOLYN2ImKTkW/tH
         hs1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946911; x=1798551711;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7x/OSg4UUA4SUPt+m85K6ksHrgOM5PKCi+3oqTRdZug=;
        b=Ph1AoOeiVv1+jKQyfjWfe7eHa4Cf8WfVZ0anCsCzVTGNBvvEtkJTkUBtHU7OofmIXt
         HioER4crqEfWPSwzvv42Uvl+OQPyMMxKeu3ifhqOxF+yU25z8lCIvJFAPMQTjFmpEsJE
         ji6NgFnvhlGSKGyfoZAWaliBCa9ay0Is+clohCbsFP95IB2Ftf5F8UR0AR+tGl3XoMIF
         KsOtqnJAPVBrlst50kD6CuUwLwM3jzqxEOu1lB0A6dnIsYZ4VYR/hcOm96lW+ATzre43
         JLN7HDR3vFHKIJU7xs8EtLBZqUmaf3D0Xg+r668FLf9Hjt5KtnE5q/sO7YMqJT5n6BFn
         0Ihg==
X-Forwarded-Encrypted: i=1; AL+hErGWamWWSr5+Kh1EJ4vJ+UZ7FvVIIOBZADZx3YjIcr/vb0l+n9WYD101986eZC5GCcFxwrxKoBY43/tEL2PJ@vger.kernel.org
X-Gm-Message-State: AB4q+uF1u5uHbEG/0nWdDeLTBPA6aEAGSZ9n4Fb82GsZrfxgGBAPx5gN
	PI/nNgplTIPAwv49u4qLD5D+YzYyA8wolr2r82gTHNtkjOJVPjMkqyff/e/VqXL9nAgWysW5Pvi
	BL78+OgTWnK+7bje6o3FuhHfQwHIvuIim6uwUCj7DsZK/BsyVtAdKGu/gc6QR1pazr6GQ
X-Gm-Gg: AZFdTZc15p6mEBBtoBrNJPfwcB3muKWk0MevLHJnYh0GU9q2Kg5DaxGA7Sx6u2RdOwM
	SXzRPP2JXzCD81nkGZSANRNdytqQNAascBlUmM+UuP/domOgNE50qdjOfUICRkYE3hzhXrIBpCn
	vn+yCV1YhdQJA5OdxCKVniAPdKARfwvxXxPNp3fQ6+qvAbeU6R7HD+H7RVqn80JTbQ1gCCss1tw
	42yKoFaIijh36eprUpgMedYrmEubccTFCTpNozujOqnLCqindJlKb6Vs5dPZ3eXep+xK8Fnh8D9
	GftLAHHmz7Mn+YRGhWQpm3XGzgX3MaQyxM+e/7p2mH5vgACKT0AIYJgbX8FLpwh0w3ujDojWUDz
	ctNC9d3yI8Tak60AQTwPIJQ0wYAEjUqms4ElHveo1/5rmJ0Q0yWVjn1gjmr7B1Nte3wSUSfkDB9
	yKDGSvtXQrjTL6Dgqkf26QIjoZ0smkeVNO7J/kiqeuiQ+qF3EqlvKjHsQBrVJvZAAxRTdnEwQUo
	2ZFsLusXOxn1Q==
X-Received: by 2002:a05:620a:4109:b0:93e:f9ba:6902 with SMTP id af79cd13be357-95628aaaea3mr331636285a.9.1797946910743;
        Tue, 22 Dec 2026 05:41:50 -0800 (PST)
X-Received: by 2002:a05:620a:4109:b0:93e:f9ba:6902 with SMTP id af79cd13be357-95628aaaea3mr331629985a.9.1797946910244;
        Tue, 22 Dec 2026 05:41:50 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4944283f8f.15.2026.12.22.05.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:41:49 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v2 0/2] media: qcom: camss: Fix buffer overruns on
 line-based video nodes
Date: Tue, 22 Dec 2026 14:41:42 +0100
Message-Id: <20261222-fix-camss-height-clamping-v2-0-0cf6d4c118f2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQqDMBBFryJZd8SEUKSr3qO4iHFiphhjMyot4
 t0b7QW6+fDg/f83wZgIWdyKTSRciSmOGdSlENabsUegLrNQlbpKpSQ4eoM1gRk8Uu9nsIMJE40
 9aCc70xnbaoci96eEWT63H82PeWmfaOdj8DA88RzT5zxf5eH987NKkFDVTredqhGtvkfm8rWYw
 cYQyhyi2ff9C8NajhHbAAAA
X-Change-ID: 20261221-fix-camss-height-clamping-4f1dadacb4fe
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: vijay.tumati@oss.qualcomm.com, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a7e1f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=wrLyjG2ZGaWn_AwD7_EA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX7XQ0/NTat2Ig
 pJxfsvZsnfG1++IKoRNPa6J1GcLyrVLOE2H7+QFGgwAeZabbblKe+YM6NlKVLqpE7n6Ghc4dHw8
 GTRBub1n9TXUZyAnCnYLYXDgWCNatyk=
X-Proofpoint-ORIG-GUID: poNPBQXEB8DVbYSXEab3RWjSFCnHYho-
X-Proofpoint-GUID: poNPBQXEB8DVbYSXEab3RWjSFCnHYho-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX6VL8kcLejEFd
 Hd/uLsgGf3adPWhT0OhAx98mfSFtJTKAGidsG18HmK9ATSInRuwDkEwnYCi1zzGKHZ0qJ5rsVxn
 79IxGQPHZPwzEsGULx0Ws3uk7CqAsA6jwGqkJxW1MBsrpvqh6csOK3BZsOF6by9ICG4337A4In/
 nxD5k75d0qAGgArtgeDbS27AhPwrDKI8ZOaHiv5v9M5LBvWNCiF762dMXte3YUTaUdtNToXvm7R
 YRoH6+6KAjeTqY8UHYuKOTItBdDyFUzNjjzK1BkmY+CdaRtytckFEl+iSYcVeIW32rMiOWH7wpt
 6PaTczATOZYRLERIPyLmuon/WDluyeLOyR8W3wpalE+j9SZd/aIDH7dmO6ik1jIeeR35Mx/pn6C
 jB32UeecrnQQOnp8PaDdp3xLnXWzh+kYxE3mRKwKK7eg3ygvC0tiBWckyRtGZe2nDeati2+2Ybk
 rj6UuKwSuDYoKPRuJrg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220037

On line-based (PIX) video nodes, __video_try_fmt() can return a format
whose sizeimage is smaller than what the VFE write masters are
programmed to write, so the hardware can DMA past the end of the
capture buffers:

- The frame height is clamped to the RDI limit (8191) while sizeimage
  is capped to the PIX limit of 4096 lines. For example, a UYVY
  8192x4097 request returns 8191x4097 with a sizeimage of 67100672
  bytes (4096 lines of 16382 bytes), while the frame needs 67117054.

- The sizeimage cap counts image rows, but semi-planar formats store
  luma and chroma in the same memory plane. NV12 frames taller than
  2730 rows, or NV16 frames taller than 2048 rows, get a truncated
  buffer and the chroma plane is written past its end. Odd NV12
  heights are also one line short, and a requested bytesperline can
  be rounded up to 65536, overflowing the 16-bit write master stride.

Patch 1 clamps the height to the PIX limit. Patch 2 reworks the plane
size computation with helpers counting the lines of each memory plane,
and bounds bytesperline to an aligned maximum.

Both issues date back to the introduction of line-based outputs, the
patches are tagged for stable.

Tested on QCM2290 with a VIDIOC_TRY_FMT/S_FMT coherence test checking
the returned stride and plane sizes for every format, size and stride
limit.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v2:
- Fix sizeimage truncation for semi-planar formats (NV12/NV21/NV16/NV61),
  the cap is now in memory plane lines instead of image rows (Vijay)
- Round up plane lines for odd heights
- Clamp the requested bytesperline to an aligned maximum before rounding
- Add camss_format_get_plane_bpl() and camss_format_get_plane_lines()
- Link to v1: https://patch.msgid.link/20261221-fix-camss-height-clamping-v1-1-08f4bd28eec4@oss.qualcomm.com

To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Hans Verkuil <hverkuil@kernel.org>
To: Todor Tomov <todor.too@gmail.com>
Cc: linux-media@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org

---
Loic Poulain (2):
      media: qcom: camss: Fix frame height clamping for line-based video nodes
      media: qcom: camss: Fix plane size computation for line-based video nodes

 drivers/media/platform/qcom/camss/camss-format.c | 34 ++++++++++
 drivers/media/platform/qcom/camss/camss-format.h |  5 ++
 drivers/media/platform/qcom/camss/camss-video.c  | 84 +++++++++---------------
 3 files changed, 71 insertions(+), 52 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261221-fix-camss-height-clamping-4f1dadacb4fe

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

