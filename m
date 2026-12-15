Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341151;
	b=mcRMgMMf/RNUPrvtxhxmHgnKh8JWdU6DVics4HLkawLYRfNgrMZH0Xf61oSBlYimE9S/
	 L1EfW4r0wK5eMmujkwQWoGJ53XSerDDPYGF2MzfYmLdxqRS6a4c9DuFpKn4cDUqkesQRo
	 CkEgfLNYYfEb075+nlL6kEBib3qde3kZ6vkFfdiHUs4ro/QjGQtVBy4z9Dtygp/TR/FI1
	 Dcr5FT4OpD8zNl1CRm6684EQxEUbf4sbYFX93G4asARX7Rxc1zISNmuoUozACEY2qLppn
	 OOwfBxRI/IjqHReMLJSrqQaDmEIs9xPm+ocm6OPaPtvihoGnoCZ2A5KqP9kowxGCaAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341151;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EWbGsEZv9Lhjz0cuqKdsONeYCzm0nJyQNNNFoqHNmtE=;
	b=4LR3Z+ar1IAH2PgVjf9VdufC78/tI6PUL1Qt4R6MJ7kbZQIr/KQX5E6o8McWM0ZP98QY
	 KAd1Jv0XWYympZGj4z6EqkaFulW0XqTmaRqEc+jniaTmNIJSbW1t6ZknlaAVwpoYdmuyr
	 qdXloaCK6FGGtK52FpfOS9jFVwnWxuPg96T6DJu1U9qsoWzVO1d3FjBIfEbdOEjJh4kPk
	 Q6VIUBdFGxpScaShxUSvSMjTAB+j3SFI5MQWq1tjZ1KciTvZxzRyYjvgPPZdbZiAanUOs
	 SofL5FHJ0FzZZVBV7H7bH8OoM/l85UXrr7ttV7jNBylUzf/u7YfgLR31a7g3zzbwGeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kN0rzoab;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MJ5418s3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25647606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25647606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kN0rzoab;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MJ5418s3
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Ze9867014
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:25:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=EWbGsEZv9Lhjz0cuqKdsON
	eYCzm0nJyQNNNFoqHNmtE=; b=kN0rzoabEG1Mwae2IuWq1fCaCAeerR3+8qZNJE
	PJKLLfLGIt6Qjp+02SHmp7sFkbFHGnz4xCxpTuHUCW4mQLedTJUVeK5DjPEBDHEZ
	FlAum97XaiHaXLVFwctE/YYeJgIrz84/1cQf7MsFWOs6CrGab9vb4PAUuuYCGANt
	I6T7jsvFFPEiUwou4RIF2Yp0KbM+bRj8NfGDXNVSYtyGZqSaX47xGBpyhtxUWH9n
	jqM/yCSJl20twfZsz8yLQGAyMVYYhnbzlyW+P5eN0hQbWSDaL8skqUv4OjQY9QQD
	gYhEHTRCSCfedcVsbijvyDDeI3J930Rcj0RxKODBNCDFunLw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a1js-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:25:50 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040c6e0ceso8791785ad.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341150; x=1797945950; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EWbGsEZv9Lhjz0cuqKdsONeYCzm0nJyQNNNFoqHNmtE=;
        b=MJ5418s3jL+mkwMcfrbyh0Tcp/GWoXzPNqpmMnzn56gXtUbiUzXMZi70IZ/0Pn0OD4
         Yv6ua23jvPkQEQPtRqjUqddXqAwDPTenzVasaHd6ffbl6KErLoZgT8M9B0p6S0JwJFcl
         FV/O0ki5AAMqSdpaF4yZAIRsMwf/QxyUQ4qf/wLLjmfPp08BgTDV7//KJew2IHOFxBpl
         Mi9Goqw1z69/WuFt7VCYLgGbzydRMwKK6ihU6GmQwk1j7BkDDGWnZ9wSzD1JTXwRZwtZ
         XlrCgu8RrbpM5SS9Uvxx3IFoYVKtS7d4bBFPTDq37AO0DIlNecNfXG0xbraIpyIpM5Ea
         AaYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341150; x=1797945950;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EWbGsEZv9Lhjz0cuqKdsONeYCzm0nJyQNNNFoqHNmtE=;
        b=OMNA51mX7+y9bqi66q2e2yTEm1nSIrIIXcZSCXm6tTTl+ndZ/sF9Fr6itu75GnAYZ0
         LWNZXezS1xCbueO2yJbeOryUYoNMKom58LPpdAnY8Vb0h8bY19LnCelX8lKO5/AX/8Iu
         WL6qOiL0huh3V7B0TrWa/i57F1R2Ia1nyR6m6lSG8EA7+6lvKQB+9Dfv6uDau35jrEH2
         rHSASo6s7V0DEfAf9lYldUeDm0C/TnF6OiXJ79FacbKGB7OcmL+GKzvrP5gD0FS9eJVW
         wFb/6SxvphW5gNkrJBOyLzVFuxEEmTxSNt1w7kZ/lsNcV4krXMJCAalj6d7sXi8qp/VY
         4QtQ==
X-Forwarded-Encrypted: i=1; AL+hErGqU6TCY2TVP6zqRtslLp5SZcVOBiueSTy1t6eFKhLL0uBHEe2M5JChlxQjBVEj3NuHNPRkpN/KctC5yu9k@vger.kernel.org
X-Gm-Message-State: AB4q+uENUFHoEA1jHJv32uUwnCK5mifO1ZtexaOBe+ia9qMwxtbhIeTz
	dETv4AZaTm5UpNUeMYC7l9xUY/tnOdfl1p0Jxt6qdqlhX4EDEgZnCNZrarzb/qP41D2fLgEDu8k
	h5tfrUJoEyhkQ9EZpZmsRS03q8RlrSgIKC9ZFqFsSy6Lr9hxNLBQ1zrA4n8E/3sJl1XqC
X-Gm-Gg: AZFdTZea22qnWhoFmg389wbyNCfQnNt7rrP6GR8N5D5ngGiyPpLhjI6r/57vDjJ2zKP
	fTHRzVeB20Ncb1z8jdCQw+ej4RK5o8Euk8ZSp711IapPhMKxngKlA+j2qF3ZkG4G4nyjEB02ut3
	C4sRHkp7WPyeB+Xn/PT7yJALOceN+suxg+d6VOzrS6PnyxTOx+njdRP5PZOlJSphYgQ2yx+IXFC
	YPWP/6tHDppG27TT2g2b1fXIUOM+Cg5mP0nhkiaTCbihBJcyLz++aQEnjPcv9Cnl3GUnMHPskaC
	svf486gdB1JzCpxEEaNRYfdcQ1v+OibvYdy8c4lAMP2q9h7hC/1V51MwvnbfVfqz409ZtKI3QFr
	YHQAAwSnyum9yN4PIo5YwQBrA5UBDhxP1AQLOxnrNX7GV0cIz1JQXKtqKsB7dxzVGW0oxu2hkVE
	ZB0yNvTM6UkFC1Vpw=
X-Received: by 2002:a17:902:d98d:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f5045b1d5emr20354195ad.14.1797341149624;
        Tue, 15 Dec 2026 05:25:49 -0800 (PST)
X-Received: by 2002:a17:902:d98d:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f5045b1d5emr20353875ad.14.1797341149169;
        Tue, 15 Dec 2026 05:25:49 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e2dsm20290375ad.22.2026.12.15.05.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:25:48 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:55:41 +0530
Subject: [PATCH] clk: qcom: gcc-shikra: Mark DISP HF AXI clk as
 CLK_IGNORE_UNUSED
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
Message-Id: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANQ/IWsC/yXMyw6CMBBG4Vchs3YSW7wQX8WwqOXXjhBoZsCYE
 N7dqstvcc5KBhUYXaqVFC8xmcYCt6sopjA+wNIVk9/7k/PuyJak18CWh2CJ49CzLTlPOnMNf0B
 zrtGFhkqfFXd5/97X9m9bbk/E+TukbfsAtUfHV30AAAA=
X-Change-ID: 20261215-shikra-splash-clk-support-3e24e873eda8
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXyptee+NBDLZ0
 +KYhHmxLrNTp1/PGfkWmcguxyF6Nf1D3IIAUOgyGqItEfSBHVB6tqosCyWuPzw93ULKclJPmsYH
 OAAiprdNvKdkco3qpicACLeDV6zxqvIXs0Q7vA3dlKwaoP/y87qU7CDUo7xVJkKh8CKat5a4VZT
 nOOj5wVVBaaxFrLlN+2jzxuQk7F7GwZN2lrg2Zeg4fWJ3neK326BP9nL5TrWVlnAZB2fc3x2eVI
 K3xji1L7FoqHdPeXybxlSj3tHr3iIg9TQkIIwo75VJ4plToj7YBvgZUxIeqP+gp4O0texIcgzZJ
 6uNY+FWgAU6Mk4H+0YgwJRyQ1K09uNc+HpcI/uSqJPzrn0I0X5AUyxKfGkVtFgX4UJ0+R/J4NDX
 MWGqFzHbIvWRCZ6x5pUHO6LY+ygNZwoMOe0nkJnwKB7ggBTaIjJJ/MB7K1xbNGqKdtz6L74AdWI
 q/+oxJ2vfzU9BXYrFCA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b213fde cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=dD2_txrACU023sDQfZQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX16TXE6vi80F9
 a2/Qpop7sh5wNufoCcl0DoyMJ08kUPo2s9MRgMoVnQXWUyW2opmRoRysiOpJpw1vKCu592kNqVi
 ZkrsHP9/B7+QymlEjQwGclQAwhnj9e8=
X-Proofpoint-ORIG-GUID: VH1eoW4LhwYxlWfXCOJMVLNLvT16_E_8
X-Proofpoint-GUID: VH1eoW4LhwYxlWfXCOJMVLNLvT16_E_8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

The bootloader enables the DISP HF AXI clock to drive the splash screen,
and it must remain enabled until the display driver takes over display
management. Mark it CLK_IGNORE_UNUSED so it survives unused clock
disablement.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-shikra.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/gcc-shikra.c b/drivers/clk/qcom/gcc-shikra.c
index 5f717b0c9c39..ab10e3bccf8d 100644
--- a/drivers/clk/qcom/gcc-shikra.c
+++ b/drivers/clk/qcom/gcc-shikra.c
@@ -2489,6 +2489,7 @@ static struct clk_branch gcc_disp_hf_axi_clk = {
 		.hw.init = &(const struct clk_init_data) {
 			.name = "gcc_disp_hf_axi_clk",
 			.ops = &clk_branch2_ops,
+			.flags = CLK_IGNORE_UNUSED,
 		},
 	},
 };

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-shikra-splash-clk-support-3e24e873eda8

Best regards,
--  
Imran Shaik <imran.shaik@oss.qualcomm.com>

