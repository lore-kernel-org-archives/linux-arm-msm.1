Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908763;
	b=Vk2qjuhBgGSwDrCyQ1tSUDJMAYu8kuVvO2pYn3qDKcrWK/VajKLKSoXV2Yte/5oHsLxk
	 ZUsfj7KNQOr3QlwPD3cuvKVOdyC32nDgu51qxDoJmr2obueMC8zGqlKfM1hMO0KUIIPLk
	 4tmIFGUndI+nhe+2AGt9GLVWhuPfI41r10YgMqQa7rGgfdLNE41OsbRTqDmGedZ1rWBcX
	 rCis8zQCCgX37pdItvXjcF6mNUm9vHPLbNU36lBlsPy/vSQT/EM0fHjnyr5PcuCWsZrMm
	 Z3zOMLwlwP60Mm6cR42J4yIL5YLT31imBPDr94hK7NhrakJvzNtazH2EA5CgW12II8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vwICWSgKkG4fW7ae9DcHBe9+D4HN/hkFH4mftlzNAhs=;
	b=5gnrubUgkfaWVXdqN2mXdYho+YGBkHCAROWSEDcpiAefhuRgOR4dLZMO0NSzXPVapekU
	 nrSsVqnO5oWMcxYgrdKZqfSFaUUJYNNurPX+NP+Ljh671AJPuXw3uSFCOB1Yyke7p1Maq
	 aU/2XKowXqe0mTizQghLOhVsVyG30HCp5ryNja6Seep6agsqbIcJbntcWNJHFhnYNjye2
	 CIIpjDIS3/NyfMK4Qgj3iAflIdMkM6iEmER3uiAvFPHr32O8V8gc28FuXDBLAXeKm0yPl
	 q9pHZjFj6pq40jQzaLNFTjookSOBcXozr++bfnkqo3kk6S7Ovad666HMr2PEltkdEKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cVu/I63p";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UewLJ6aM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C5D60A2612
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C5D60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVu/I63p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UewLJ6aM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0jxow2122268
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:06:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vwICWSgKkG4fW7ae9DcHBe9+D4HN/hkFH4mftlzNAhs=; b=cVu/I63pFQEgiQce
	DQiAvYh8Owls1/+D0Ai36oFJdZlNA/LJjpCEeuTWrmPxhRMNLeRCOKrWKxIoA34p
	/ibtoWmB6qIOHfsqNNElLsRT7RtxHZIhWXgYi8yhfSmD/ZQvF1dfk+f+SLFqZ4hj
	QGvGWXEn9bxpyZF3VasIbfhLzH7/cav8EWh55lyA9IGiuaOUSowjheLO1yn5m9Qs
	lc0ADRAXbnc6WQDK2i6SwJXUdt6vcUXAa8upfVxuokIH6w7vSmNZrr+FbQ/hD6WW
	6kkNJOP9rOD+TeK40OlI8kvynQlS3486ryltFynJXATajxKuekotG0HRwZk4ocnH
	JKdlBg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbug8uty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:06:02 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9547fb7cacbso67929885a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908761; x=1798513561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vwICWSgKkG4fW7ae9DcHBe9+D4HN/hkFH4mftlzNAhs=;
        b=UewLJ6aMMkFH3qnzQF2iQsZ9l/G/angBROdoCn39TGrQrwGBnnQbVTVduVowV82fEp
         ugSe+3TKcwSQILQ0V5wLiHCkWmI1KKQKJc1++JIgPRkbEVaiqG9SKdOLWePJOaPO+11S
         4Tx9orT9yMrCEcvzIQ0fMu73XE2lu5w9d4Zs89f6ANtVxTN9AB6xzBXTVcCYkyHlVqfy
         J42qgAAA4s9cJRs70RdB0lGVo5qiUtyob8AjoVg8zrUzZuA8laf/U2yTK0yQMg5bxZeV
         6mPMeUkQR15rz7ATJp4vd8nAXAJoahKzRsVqmbWjH9gFRLgURiEv+r1nbN1sF2pEcpRD
         cKUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908761; x=1798513561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwICWSgKkG4fW7ae9DcHBe9+D4HN/hkFH4mftlzNAhs=;
        b=h93f+1cNVBGs//vch0wiER/QGJERP9JAyHoKzilRw4aBmV45yDJCsf67ntVeTywVi6
         nGzQzbQkTRt6CvtK7wvMCUKelNZLzcLIV0fIWq22E+cwE9uNy+PIDvCMl2Tj8jPO6Wqh
         1Fwt//rCca8mn434BPCl0qR94McvfcROrXRJ39O5Pl1Q1CNBWuTIBFOnDzb0jNfhwqEw
         Dne+1Kil+ocPe4TomaaiKzcvu+bY0hXNbZC6QOpYtXmeynLvo++y4fS2q/ykb+Dze96V
         KQj+ofbyuv/ytBll6WVLfJV58SHihWg6aeGT7dh+XdYY3jnzu7O7uh4EDVfw+v2tY8Kn
         WBIg==
X-Forwarded-Encrypted: i=1; AL+hErHWPHW1ui3rDMSlpLVBJZ0CrS3KXjPqXupSFvOPWZZYTg/y6z98PyfpcA+kjLrxC26ghozNm2Vvs9eUAU24@vger.kernel.org
X-Gm-Message-State: AB4q+uFEyXapBroN4kRe5Ig+bXVMD5BweBJwD3dyT5trrPNPa0zXLjTB
	nDvhN3xvfVjdO24gHi1/Vp14z5BDkbVxNPbyTvMDKy8//bJLsoCcJTR/q06cS+sKrjozdPUNEcD
	kQFr3+Qf1H+NBxFY8QufeFf/K1wMzNvFXrieNJcbRpFlhXDrkvbTx2MUu8suScpcgE3Jk
X-Gm-Gg: AZFdTZd3DsUdECWJ8N6ymVOYMz4+Yh2ae0ZbwuimluTC9aTNJ6YdXLjXQk0HOQnvhZ1
	PYx14qW3fr+zmYUqMtFGCKwZOmSrVR1ZwBuG0ZPbSb1UfgV4eHGNuJLa36YmMhvJMkjMP5QXrQ8
	D1nArGc8KZINqz3UjNvSRzZ3PE/vyA7OJkC/uDse7fZr8lK50sCDrB4bo3ZUmtLA9CO12zE0usz
	slqMAL3I7laXklImt489EONGzhSOIf0AdAZj01Rlp67/91vcyWEyZedeivfbSe6CPhud6b5LR1q
	p+/axIDCKoYDS0COEt2GQOg2j3kY5sSWsO8+1FN92gbWwzVZPof1EOGYvTr5WDHZq4sxUYthR7r
	jGtnaKGo6GuaemzW7ceuxsw2yuKBFbA7p0wWkVgbxkfzRjlLdilEmO4UqHnWA3vsM+USM98CNo3
	Xrr1CdR+9w+aobRbN1bXOYXOsSTuGJn7gdB4EUoJYhPflRL2TRYIB0bbR/htJADwLOb32cD60s
X-Received: by 2002:a05:620a:2587:b0:94e:9214:31e0 with SMTP id af79cd13be357-95627d1617emr103089585a.4.1797908761127;
        Mon, 21 Dec 2026 19:06:01 -0800 (PST)
X-Received: by 2002:a05:620a:2587:b0:94e:9214:31e0 with SMTP id af79cd13be357-95627d1617emr103085285a.4.1797908760590;
        Mon, 21 Dec 2026 19:06:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:05:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 05:05:37 +0200
Subject: [PATCH v2 5/7] media: venus: vdec: stay in split mode once a
 session has entered it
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
Message-Id: <20261222-venus-8996-v2-5-08c60b614b83@oss.qualcomm.com>
References: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
In-Reply-To: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1870;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UFWLfDS4ES8ytUKN1julZoJf6pRoId41MdM3hUAB8WQ=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsp6QSg7i58uu2GLLgojcuHL7gTIb6uwdyJMTFIz0GyqmWKj
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrKekEAAoJEIs8ij4CKSjVTgAH/jlv
 g3HbIzlPmFXQ1bzKqz8gQeNtuL7Q5zJpmSVutGz+DliC8zRkGVbV23bs4YlgRd9HozhsDb74GRA
 +zCXi2V/vDPQ25QfKCW11oqRNOYEegMHG7qz/At+UhSU3PVOVNbZ935/ML0v5wCj9v+VVSDJvsU
 mnW/5NQbExZBr1gOmpmrGpXjxz6MV/v1FL+XcrUUXu+Fm4xtsBKF6yV2sOHDkuSvvYgcc0gRkYI
 AETdoDXvec+vqxV3NqTQckuKrzZ3qozWt6DaFjlViRh7fO94lLwdJ6XENB37mXKXT4wq+YUDbuZ
 9CeQ0F8Qq+OTpvER9qiZkaKTnw5RHHgDhSw4UTM=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: wUDKh3XHvgJn-3sSxqrdKzbmGzbzhCLc
X-Proofpoint-ORIG-GUID: wUDKh3XHvgJn-3sSxqrdKzbmGzbzhCLc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX6LW+gwX8YWnK
 hsDMc+2DhzDkysDq2yrMh7Y9THNKUwzLCIsbguUI7+4HjcECCY9s0LX6ujGv8TCc1Vw3Z9KBXsp
 2mWMwvgvEc8Zl2eG0IAiyrA+lvy0xyY=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b29e91a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=u1_7pvm1po45IwlhK90A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfXxM1NcHRtcGdm
 D7YHKW8Clgf4UdAD2BNKi+QNT996ARsDiKCDeXZzJ4XRZ0UzcbfRjuoqtIBQ86iDhCYJfsCSsn0
 iI/vUyoVn/gOdeCSnWh+8Tk9nbKLSWAWQpv2RycJgjw/eGalh5NYYiAqRyFIuCAZWr6FGlnw9Qf
 TkYvuuUJ5SM46+yKi5fkrJv3VhqG4pzneRZCrtGnpnA4lL+j0luM+ZNc6kaePaHOOIvNBOvQrcu
 SLigRb5pUgETI8D/D3nUTc2H4NPyznlWmfnBGGXWRCkFNO6tonpTOnn8bdn2syzDMrXchWGD7bh
 r29cSKI7Ejb81w50Pid0HsR0c7hl0vgVaf+cjUwaKkC8MBFzpVFSJT7jBw3sAiuPe9VmHavAX+p
 E9DTH7OalurbYWM401qCDB5GTfmxM6QMXIXAUajJzLAaKh/cAHlww48s/xnYSOjs4mgPkhZX2+5
 2j8wnGco9Sxio6YRtLA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220009

On Venus 3xx the decoder only uses split mode, with a UBWC DPB on
OUTPUT and the linear frames on OUTPUT2, above 1080p. A stream whose
resolution crosses that threshold therefore leaves split mode when it
shrinks and re-enters it when it grows again. The VP9 resize vectors
(vp90-2-14-resize-*fp-tiles*) switch between 432x240 and 4096x2304 that
way several times per stream.

The firmware does not survive re-entering split mode within a session.
Its two-stage lockstep pipeline is not re-armed: it reports a NULL VPP
frame info and starts VPP on the poison handle 0xdeaddead, after which
the decode either fails or the firmware writes to IOVA 0 and triggers
an SMMU fault.

Once a session has used OUTPUT2, keep it in split mode for the rest of
its life. The smaller resolutions decode fine that way. On MSM8996 this
makes 24 more fluster VP9 vectors pass, with no change in the H.264,
HEVC, VP8 and MPEG-2 results. Always using split mode instead is not
an option, as it breaks field and MBAFF H.264 streams.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/vdec.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index c012f550cd31..5116eecc8573 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -792,6 +792,13 @@ static int vdec_output_conf(struct venus_inst *inst)
 	if (width > 1920 && height > ALIGN(1080, 32))
 		ubwc = true;
 
+	/*
+	 * The firmware cannot re-enter split mode within a session once
+	 * OUTPUT2 was disabled.
+	 */
+	if (inst->opb_buftype == HFI_BUFFER_OUTPUT2)
+		ubwc = true;
+
 	/* For Venus v4/v6 UBWC format is mandatory */
 	if (IS_V4(core) || IS_V6(core))
 		ubwc = true;

-- 
2.47.3

