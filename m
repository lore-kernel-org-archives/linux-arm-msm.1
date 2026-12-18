Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594967;
	b=iHCOT5CQEgM1CGNTfE6hyLQF/rLPvn/l5XeTcNLipvmE0c9SKsGDiZapWJ8PeR6w2hfN
	 0YZMiH6mX6s+YRt5QyZMMxglbJjg7OuzJ4B/0ym7NfvDb4OfrjND8nd2T02F9buKX+MG0
	 2PWH7A9Ne6vTMxCsE97omJJ7DKCll766Yw1RSnqWbm2PD5Adz36QsJ7Qs14FxENE1HJm8
	 qVcS8Ovp1isnElMH4UpG7rBlw3cqOTM9i4dyTmUv3YvC/1J/60+pOeJdLaXGf71US9n/z
	 4Sg5IqrtZCZ+ZUHAdLA0gvzwx22Om+41x5TyNeqQsXCR0WVqiwqukpeVZWrNoFcijyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594967;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
	b=NRlGU+6xUj8yLK+fPIl8rXenPhyTHc3sLQkzZp3OBB+HD+vgP8NZ/oRKVOn/F+ortGgE
	 ORkBpP9mHVsMrb31R2Vmi2wrbAn3KRG0s6ra0meuT7uixZDIDyXGx/T/MgAB4XTfe4KBS
	 pcVpMRGv2GvQWPWs66UikeHjUEYESf74fqNxteW+5xPhANXk7jEJdAoLmcHTJRCjq+1ys
	 sUHb3xXFXfBimz0BgrWr0e/nP7GdOPAWrAhPj2s9762fdOH/PXPswxgeWdtAUjUAAE+p4
	 p3wzH0XlRXI3zUdXtJJszGqr0pI++yGXApVJv++LJ70wGz2Ur15R5oKUC+1J+5maexA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFfCRsAJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VLlQodA/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A16060A262D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A16060A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFfCRsAJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLlQodA/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6aO173565
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=; b=HFfCRsAJWb63YwVs
	5+CVgKSFfqh6lEnWwG9wsWg1/F0BA4fmISCXw+ZQ8o2xAeQxmImAetaMs1+jcPIh
	si6V1jtehIIJ+fU//37xXlNe8mDlZrU3QmbF03mvw21Rq5eMjOES7dT94hRO0f7O
	KUcwhaJV++i7H3ZdK1OZU43yazz8dGIQ55ZNGQdrW4SwNU1PE+6PG8E1CHQL8MAn
	C3FmPKr8DwBK1hM5PNnSNvpFZMi35aLeFJ+vr6s2sxPdN4J83Mz1LR4d/gCn4xvN
	ug8u8YT3u19NXuJ5/foaOv39QCWZspVWB0lbp9RnXGY6ZLUFxw8fNg/VZlI5PzDS
	oYS4wg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmdp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:06 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so401877885a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594965; x=1798199765; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=VLlQodA/f9pYFf0POb9S+PR2gnvRvQHB14weJslNdqUyLsOz+E48L6OqFHn75Bx9Ks
         oPLifXnBVAEk9CsMtws8/7PE/PKt9MkFgT1R6IETWwgC2Bbo+taCjT2Oki7FqcC2QCjC
         sJSATw7iZaBgKrwdOO+wCxtJWUAgZMKyTnhjuVZ2sMx5RT0maQgkW/JRFPkSVjFzr0Sm
         BIl5t1DqxbN/F2Bf9ShYVKpz0gjjD9WxrH1fRDGUXxFpYyZs0H0Q/ToWRwRpOSL/doRV
         ak7KJgqTDFA2n40cGnJhd7if/b64mzUqlj0/PUerRU2vu+eZkrBauI5qIN7iuO1SCeEa
         hgog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594965; x=1798199765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ay/HUfEieWwpFtm5f/1k0xUPcqP3e08oQLnXtSznU2U=;
        b=xjuGcnBTSns3HsYlEuOvzzY4quMy4xBLB3Xe3iYkKPRvH8tNEU+OcnGMszUy52qZ1J
         wZw8otuJH5abZqKRdhmICXqGI2oGrmr5wh4l8uBQTa+KQgUGMgs4Q78Vu+5g1AR9KHpk
         84drLccFZdPEsyGYznbsKr1Xfl4MfBk+PbXdQFcQBMvsqVuGUJMldFrn0Hwewmg0fH8i
         yTc2FTdt8LY0PJDzxyyIfAr7JTtZKUCEAp6L3bDBKP5ODbCDMG8eokerjyiHa0siZbgG
         9jbl91exlmShco3Jsj4hKWj67YyGXaQ/ZRpL37Xjbbn5em5yG9gfWrfHorVck4hXfZRY
         H4zA==
X-Forwarded-Encrypted: i=1; AL+hErGlPtjuhS1i4+B6VYKvHmISJ2TSvFwV8xVyjFCNrPxB3Ny2BmM80UwLbD9ZBmBbKkd9zq26Uly8y9zux6gw@vger.kernel.org
X-Gm-Message-State: AB4q+uGpBQLRHdI+IjR0VT9swXmJQC+O168wikLjr8q1J7Fb5x6cKBax
	hTgcVeXBNA+sxqTMB0M5IGvnNfRw98u6jXY/HH9unoKMonZrC9+bDIuFrVy9/Yyo+Hz1gB9FHKM
	5AYOTOquks5E9lSPHfqat9qb+Q35BLTqL0kqJxaLOV31dxCLJNK9LRS0tQaxrwIr9uZ8J
X-Gm-Gg: AZFdTZcS+xblIXQTiy2RR8JVm7b6tJcoO4r6WNC545TAN848g+JqyJoLfOFOdbxkEvb
	7hV9fNlDzAZyxsbXsml5a+AbuW2iia7LSOYigoyhYR15lQQfE8Ns9cUsNM8zNoX+EBZTSLksHKV
	06F6rE2BB5SE3Ld2+prnxirO81wnpRPX/QgpB+GEgxObD0/e8hdVmteRZESMDNEckxCbUIniZwU
	sLhP1CzGRP86g6cx/A3Lq8FMSdWnuv+zlrKCx+3d7aOuy/vCsH2XpmrwPcQgzqFgHTWb5JDbgye
	Ht42FvVO2GzmATm29mu8CKf9EQCLLx9wXTc7+bO9Dher5zSb3Q5bhgKdbFjxrmffvrg9ft9AQTW
	8Rw6aCFtKbeHRil/Peuiv30tpTnFXONxYOzYbkSr46/EtV32DagwlQYF4rID67d2PpGvG83aH/C
	PkIwNeSb6rb0HYMgJI6Yg7M4PtINPkNgsdhrapJHtajj1y9ILIAHZ1uLczyFKk1CWrgofKCtDB
X-Received: by 2002:a05:620a:4116:b0:93f:309a:ba5 with SMTP id af79cd13be357-94f126cba96mr1042129585a.47.1797594965323;
        Fri, 18 Dec 2026 03:56:05 -0800 (PST)
X-Received: by 2002:a05:620a:4116:b0:93f:309a:ba5 with SMTP id af79cd13be357-94f126cba96mr1042126785a.47.1797594964866;
        Fri, 18 Dec 2026 03:56:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:33 +0200
Subject: [PATCH v2 10/26] media: iris: send a single CONTINUE when resuming
 a Gen1 decoder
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
Message-Id: <20261218-iris-gen1-fixes-v2-10-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1560;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=07BnadAV6Y+IlYM5WeoCCwLQeyY0OLYIixOq9nTf5lo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR82msEA5PgeyoIFG+FdGUJ20IL2F1f1TzTMM
 GMKWhabavWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNgAKCRCLPIo+Aiko
 1TUTB/9bdvLxizjpwAlJ9vOMGrFvmcnup92vK+aXLouZYG9AnVGPIyeX19dybMkfRsH2d+Bw2bd
 LJkwi9bdvRHWvZRJwY23C7Nr70jCALGbVo0RTFfgDHuItnUwlQUaQutgjUHuQvodbFdFU2797yO
 kO+1FAma1gj68WnXTYCtMhPOKvW/rd+X6BqoG250wSLZFHwxW1GdVqBE5RnWFeKRp9Kqxvl8Jg/
 4nwF1zyln591g5o8f9u/zbQDCEhQYsIgvzQJSoHWaFBjtk2p0JparnyCnrMeKmRRm/fR8fqS4gM
 yW3aiDVwmugIHPZ7bfqKi65QSsaxaYYG+j1NkqRLWDwrA0OZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: VFZ0SO67a-l72z7CGp2xFDxFANQ3BgxE
X-Proofpoint-GUID: VFZ0SO67a-l72z7CGp2xFDxFANQ3BgxE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX1zHFXscCntU2
 bKkJYTzrc4TNdjQ/hkpj90AbjY4eTpLUPKc6DyP0bKWmcsflVe0nAEmoiT2sW4r10kuOA6kfuK1
 1/xnZQh4c/j8sDNlzDoYgGmCRJyH739Gx+hMRthezmCtaPE2SDIDtvNQU8b60FmGeaNroEFpxv8
 4tTfqQsnLlduA20mN/AwVOKSnAcVnBpMQ+ZbaM4pzMm+rd82rf0ta4xOHXaknpiLWt+2bwVXymm
 1EpbyiRDZU1PJe4rpiOYvfSNERWMEI24gI5gvaM1jVTzRL0ZqLXydYfPfg4WPSIAuhVJu7Y0Amt
 6DqNEXNNSNZcSy/FEP2oYskrudBwjqnKSNqFC2UtoDJZBrk4KMBj4PXjv1wTuPdZot204Yw713o
 v5j6Mn+GQ2kpsc5GqJzzjHPEXVIYWyrQAVlrj1GPTfz+S/QT6CzS2m4r5L9totbbufrgI4QVvKz
 uDHu97rEHtiA8aO2Thg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX0/lOcRH9OG2+
 Z52fUfe/pNC1Wj8Hc//qUJK6RnWnLen9Kh98MTBX/oWbKVvpp/EL4jIx74i0tHu+WAGCzPMmtO3
 Bij5ulK/ezYjvJYnIOBaeI//JLGwws8=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f56 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zJuAT-UckmbXj4dmLa8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

When a client acknowledges a resolution change with V4L2_DEC_CMD_START
instead of restarting the capture queue, as FFmpeg does when the new
format matches the old one, iris_vdec_start_cmd() resumes both the input
and the output side. Gen1 has no per-port resume, so each call sends
another SESSION_CONTINUE for the same pause, and the second one reaches
a session that is already decoding. The SC7280 firmware rejects it with
HFI_ERR_SESSION_INSUFFICIENT_RESOURCES.

A Gen1 session is paused and resumed as a whole, so send CONTINUE only
for the input side and make the capture-side resume a no-op.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 3b006c7d51c4..f26a68973eff 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -277,6 +277,9 @@ static int iris_hfi_gen1_session_continue(struct iris_inst *inst, u32 plane)
 {
 	struct hfi_session_pkt packet;
 
+	if (plane != V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)
+		return 0;
+
 	iris_hfi_gen1_packet_session_cmd(inst, &packet, HFI_CMD_SESSION_CONTINUE);
 
 	return iris_hfi_queue_cmd_write(inst, &packet, packet.shdr.hdr.size);

-- 
2.47.3

