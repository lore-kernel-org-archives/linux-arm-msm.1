Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316830;
	b=A0MkSoDDNTKrdDFE5hO05xb2ZIMDa1QruKZw+BLSxljWM4XYi+nCcnzHNJ53Zm5i82bj
	 i/GpU3eVjZ1YR1k8GU+56UpkOlP1SoQKX0DcNTV2QKDgAIiE5Ha22NR0iuAbT7MFW7Kx5
	 8eD5jdVVXYMb2UMUKI41xJDNyUfWK8UPAQyVvhSCP3V8WB3s0cYmKkmV+x8prCMtZB5wM
	 mqQkZcvZdzL7kXh7pxeyDiEgGbIaxLkQco9KZSpmKWh7ioTZzgofQD0WUo53YWqUOnSdd
	 81+/qaq1gtuDgEny9FOFHzBScZmMPvBoSHKwmU7xTfwsV317/UU3DiBP1TzZOf80Vwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316830;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MkjMFu2W1Rnmv4c/eXC89D9gxtv5a8roOC4wal4xxwQ=;
	b=X2NKUNbtDNFji9qmh5ygieoExhPrFK2+EZu3s8poF+RFMR1coiLFXA7B8xaMvVGiO7nr
	 5tPmse7XP/aMPyabF0Su3NlTPk02MGPNdFWEmLW6IxB2n0BzrbYKfn8tUhu/n4t5wIE2U
	 9vV1TuTfkzlTVNvTXJW68wSfsViTiPp1gJNLIjxKbCLkmxDrJeeDrJAC18FWTb6H0SxE9
	 gJlfLIADJgHgTWScup4RNw2nqvH5NIoU9s6aYBz+wG3zCS1eCjaTByPcb/bHweRPwcIvY
	 hWaYU1vy+xAMfCeN3Ya2rcM2T184Z+OgwcXzAyl23zxTbkOpUClmtUM9XFztrgqr9Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRqrk461;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O7kjkPru;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA1360A2615
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA1360A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRqrk461;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O7kjkPru
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Gr8ZG1992525
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:53:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MkjMFu2W1Rnmv4c/eXC89D9gxtv5a8roOC4wal4xxwQ=; b=TRqrk461HcKR3Kd1
	31HhAjd0sCICJ+WZ+t74wWrHXu90e62HRRabTrSe+SkCk+fPaXvW1jFOmS1yPwoi
	s0YFTIQV8J6KyIIy5gbkcFLlvBWlXoElhI8PFFDdPXZIfg58ThJfipMLH2oFdKbI
	5cHtsJPlXIGsQebD8Tp+W5lSnsVyYJ/+uVk2XcSoxMn4VyaALfJVx8nc+DWEQ7ms
	of9LbOUQ/HRuT+hQ36sMItnSgr4VmOOKwQkB9XiiRDn4Rx93D0wFcrB9N11RepUL
	ATKrKxH79aYQLdmV7ZGQsLYvvBIKPD7bztbYjKpVbZ5ncEQRB7QWy2pW6x6gKDSn
	9OrNRA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbcbc003a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:48 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e09f506e8so2502640241.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316827; x=1796921627; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MkjMFu2W1Rnmv4c/eXC89D9gxtv5a8roOC4wal4xxwQ=;
        b=O7kjkPruxkUVDEUgTDHFsySgJApb79sPcemtaFxMFC1T0267GgJtNL9wirrcsJ101U
         fZfM3QLkfYjoqkcRoUNM7T2+/kDnRInvYp6ERgRVy1uqlnp5peMtOkGzhl27uzaL4eki
         QOuV3hHy6ydMBWIV5/e8kdW1OF833UduMH2Ovr+dzAolj/OfVFCByD6wl9vmtsY2xdgn
         BFkrNp+yPrk/z7+lFj46d8J3tA7KYSPWOaUs5lrbsAHl/LHulC9pJSZ4Pe1mrd1pP543
         3J97VX+UQpYc160qfUoNeq6QZtDUkPNghOjHjRCW/k5JHHYFqR+rpb89yUHSTd24ehLP
         ukuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316827; x=1796921627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MkjMFu2W1Rnmv4c/eXC89D9gxtv5a8roOC4wal4xxwQ=;
        b=TVnct1a/q/Ny55UE8xH+ntZQfIPZ4dM+X7gGJ0BeTEfaNaUpg48Z+sLX5d4eP1OiP9
         gLnQJD3v18+VNxThVw7/D4SEjjrzb1UwkiZvUG1Sd27r5S7m9yorxWx6L4+6zq2WfsSt
         LoE4vRa8c2pyoYNN7Gs7XBRNAE0mR/dcUWfFnt3LGLRxzejxskS+qGD/2uc/FHM/yQnz
         GBvARd3w1I7pYkFqzwsk/y7ORQrjP37oSe1PEmI/LrL4t4//aei3ohFSNOwiihphiDon
         UM/48X2xWGHaBK7U/Yt2Bc1mqaULVdNfR61Rve49mLfSZW/BpcKJymjQSkxBlitirWv1
         4sWw==
X-Forwarded-Encrypted: i=1; AL+hErFhHlQVZw1QW3HX7tbs8PiPOM8kQPt8MEHroKonGjMhsHyvGUbvW90L7fSJbfnhZqpwxxAOtRUDtgWVz812@vger.kernel.org
X-Gm-Message-State: APuU4Z84c/ZHra/mrQxm6EORngDmF3W0C82hKcFpz2bD4V1FCWrvudlw
	aacDvTdoFyzTyQ5aT3rUi3oe5ly0I/UIrOnswuNy37/cwKQZY0CXCKyRcpKoOwhAxxmmxIafviQ
	qN2BL+5+Yn3FGBNBtATj4utJ7wDx9Sxzx+wlKSmIJeUPf9s6G2mfoh9wBtB9VWgjOZttz
X-Gm-Gg: AZFdTZe7mh/a2mVAiYVc5h+VUTB4OngP843hhL6DmT/ynmu5IriJrsvMROchgutG5CY
	nUpyqeDOHoVXW2QJ4Z42NoLdkDGykf/kM3glpchKIfvXo+mwgmkznrWahyO0cLxNO119ERHozTA
	MyUqQrfSdPEytuHSdFIf5+BH/VxUpaIRRAkJYU6/y/MTJNhnQF5tqKZ+q9ym4GDwuEVmNZQ6Hgh
	fPGVLWQWWghdVGm7p9BgGnMIY0ojEfwH+xs2N65dStXS5/6Ohm4LivSOnIqqThB3qDOs7kX+7Hz
	wNsZ4bpD9C0mhko6uH3J90DsfCdkJ/K+0Lbg3e5DkpYXjRyzdqg3GDE2214ZKozM0faAsaEtCdH
	omE0xUn0XiewvHkWY4bMJnwBLwxLWi8kMgiBOE60JAWNnolQeT4UY+LumIhIpmI8jvAOy1vSU29
	WLSLybJZW2KTi4cCA3BkTmTkv6cCJRVHpJN5cke8xpi4V6c2LFCXx6O4pJA8mvZ9cPLxbUgr4gg
	JUKd8zPLJUcRfsr9dyDXucZFqBU
X-Received: by 2002:a05:6102:5cc8:b0:7c5:4da3:aefb with SMTP id ada2fe7eead31-7d7396b4513mr26883003137.34.1796316827080;
        Thu, 03 Dec 2026 08:53:47 -0800 (PST)
X-Received: by 2002:a05:6102:5cc8:b0:7c5:4da3:aefb with SMTP id ada2fe7eead31-7d7396b4513mr26882975137.34.1796316826444;
        Thu, 03 Dec 2026 08:53:46 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:45 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:40 +0100
Subject: [PATCH v4 05/14] media: camss: csid-gen2: Report the hardware SOF
 timestamp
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
Message-Id: <20261203-camss-hw-ts-v4-5-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: RqNq-6OFWRd5FX6Z1RxCCURHVGO4-W6o
X-Proofpoint-ORIG-GUID: RqNq-6OFWRd5FX6Z1RxCCURHVGO4-W6o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX1K+8L90P5PtO
 /ibBDWWhtk5GSCcwktHmcERcd0iF+0CBQShgPtx+hkLGA8JoagME/p/1ZE5wE5zQsQmikSzHrtX
 MY6cjkKlaZ66NswBZJju6b1ARxynnmA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXzAweVyunqx9C
 WlbTmTzljTupZ0i4tITNyjbTdwrFEDP+YIWo7EzxyG7vt7E76G0+rK9CjpZtd9sDM7MbYJObA5E
 3XDClv23zzdjJ8u4FJQ6OHZ6FwIBtS/soAOigcaPElnSsWIo8ecV6/DlsRYy6GOEilSW4e+eJOv
 x0qdXHAxKgD0Ij5FimzfzWpS5xXc44Yo15Du5pHSXAnxA1i9zfwuBT7hQ4tZZV6FP9+OsOLFn+p
 qLt8I+ic4BDG6kM/nZML5HCGnnN2tmWylpSj2lzheN9HmTU715cRyeP5d2v4hfjejoFjy9XJEJ1
 7fSJBxvcosA9YGmPT42dylzTr6oQH5VRoW4ZZo0YrbDy8nuqXG0JWAr1pzDn4DzJXHYN3f51UoD
 LlXpPERJFMAoiLJefqhBI2fgx/HBkpwXxcjgaVmY8Bl6BJp7XZKGyMYEB9MlKEfEoZkCXQlDFpP
 JLuyqCBp1RTnJJZ3mmA==
X-Authority-Analysis: v=2.4 cv=F+/C5ahN c=1 sm=1 tr=0 ts=6b119e9c cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=d6NsCnqxkaT3_V1LjFAA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 malwarescore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

The CSID latches a free-running timer value for every RDI at
start-of-frame, a timer that keeps running across system suspend. The
driver already enables that latching, it just never reads the result,
leaving the frame sync event to be timestamped when the interrupt
handler gets around to queueing it.

Implement the sof_ts operation to read the CURRENT_SOF pair
instead, and let the CSID core put it on the CLOCK_MONOTONIC timebase
the event carries. CURRENT_EOF and the PREVIOUS_* pairs are left alone,
following the reference Qualcomm Camx code which only interacts with
CURRENT_SOF.

Upstream CAMSS uses a fixed mapping of RDI to virtual channel, hence
VC0 => RDI0 and VC1 => RDI1, so the event id indexes the register block
directly.

Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen2.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
index 85e9eaf78df75f95d5f44f83b45dc7a3633401d0..47b0881e9c9942eeeaef53d8aa6b466ca21a366a 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
@@ -376,6 +376,20 @@ static int csid_configure_testgen_pattern(struct csid_device *csid, s32 val)
 	return 0;
 }
 
+static u64 csid_sof_ts(struct csid_device *csid, unsigned int rdi)
+{
+	u32 lo, hi;
+
+	/*
+	 * The pair is latched on SOF rather than counting, so it can be read
+	 * one word at a time without tearing.
+	 */
+	lo = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR0_SOF(rdi));
+	hi = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR1_SOF(rdi));
+
+	return ((u64)hi << 32) | lo;
+}
+
 /*
  * csid_isr - CSID module interrupt service routine
  * @irq: Interrupt line
@@ -459,6 +473,7 @@ const struct csid_hw_ops csid_ops_gen2 = {
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 };

-- 
2.34.1

