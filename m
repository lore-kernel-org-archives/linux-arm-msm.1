Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215839;
	b=5j+H6LB8PAhLjqKUccItMsezSSunNCW9C45LYt/fdkn4C2wyLhiBLv/XdDqzEyqWaiSA
	 umWBWVVy9YWVmRNTlCb47qqwVFx+uadaHCZCM8VihWsnnABLWonilH/tdS9HeaaNanR2H
	 dlMaCDx46IjkdMEbj8O8b8GK+24gCKYLG8cTTll9GCNadusXgDCZZVBWEvBFlj828XSvx
	 7s3JyF59sH6qwqbwE+koVDXLJ8eG2vPBKKJjWgmiq3gCE9r+rTHaU88h3CHoSwbk0L3xh
	 cB8DnvV6PBQXrhu1Wb6DUbcpQ/FBCoIGAYfKnwLFnLS3Hqqi4AfFJQB9v1ZUhhexSVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X/OG3fmKnftaKuCLymm/v+sXFwwFBK8c7nYL7ocK97w=;
	b=B9gSCdQOnvhON5V/gLalopqf4En9ZYc+vRuYmiS7WEYMxA5vp91ld7Vv/ksLrOKT1VHZ
	 xNgUliV5tK2s34wxbGSj39EXLCXs+z3cMbwhX8bJpxsRM1DsfUDR3rCUjmE7mZVp2XRbQ
	 l51I1YpYwHSJpqrjk/q9fCDmW26Jkhbx0YImWaAB8ysNOiLRC28Q1MzvsN9I1kqfbMTdK
	 GBaem7Ke9nC91s4XsxONuMrDvESS26hIuP5uz1/6YfHp6fdSGzU8CGGm2X60C15v9+V2W
	 6q9GqGeWxrKR9s+GRBF/ZYVGx62XPidlCYJDcSJIQFPT1CRarJiM57cfHHRfgeovf2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ilNlbRQq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fI60xl2P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3FB606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D3FB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ilNlbRQq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fI60xl2P
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Bkgur2201399
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:50:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=X/OG3fmKnftaKuCLymm/v+sXFwwFBK8c7nY
	L7ocK97w=; b=ilNlbRQqtWSc7i81CAcgzBsF3E+tBV/nbnBCVcvFaA9aEagzj/g
	13TpfiHWkudaVDbPYlKhD7VQS7Kmv8iPk2DAOYNstYX1TIeDiVtNARtUfwqKqavZ
	ZiNuhXyVG8C3DlB748MxHtNVE4ml+SQ1u0bHBQw3bkIo1F+MFHLChbBlqEub8CGk
	7DXrmqElA2C6KZJSGWIPEklia5u/+UX3qH6cdCDgvN2bFrYpazZTWMUcF32JKnJy
	GcziSCrhrTiL03/joRx365ahJU4npA/bkL/3cpjwCQI33QVM5D0UtPpDVCGakBK3
	UspBQfGN9BpQoDP4vVaFgZBtqiSXiSHbbAg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3jvx7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:50:36 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b852fdd55aso5631481b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215836; x=1796820636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/OG3fmKnftaKuCLymm/v+sXFwwFBK8c7nYL7ocK97w=;
        b=fI60xl2PcimZroskasRU8JZ4YZq4daQOf6XKoZGTjLMk3jO5v1TwVDEeGyuTzv9/Uz
         Ft2jC0VWo12SBX0cOF82WZx3MqTKuGlOY4yyCVGiL0dSxTdPvYdmmLyfxqgH611uSvsq
         B8PImyB+KsjkBLhtlKOvv6Fyhqh8QC+xLnsaM1oA5MC+4Lwzw7xIV17elC4QHG5mQ30h
         8BCTYsLaOlms9x0fmYpMi6cNhriQpyKlSWyeDgs816sH7o7i08aZtv/kh8U8BgqZtZDM
         4Nwtt+ug6UvxbIGTGFxqB0Qyszagb5MShq30OhI15h+mq5UJAxXVi5QfF9UGiyjfl4eq
         vf0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215836; x=1796820636;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/OG3fmKnftaKuCLymm/v+sXFwwFBK8c7nYL7ocK97w=;
        b=2FAkg1xT6BznoYS1WQSdk1jzbqP+O2cx8nX09mCDJbaTRxQQI5wXVTjPkAGi6aCEBB
         6V7bE6mRpO9BAC2EQMA8SO/XV8oifrKEIgO6Nvr4x5HxEz9hDRZ9y49PqBilEHM/IiJn
         NSUozCgx8M0/inhmFmwK+XiRk0e5EFJlUVea1wgyxiiDsPNy5U3xlGELsNq410fsbPBX
         HIGTHBp4AJZJpcoUHQ6SR9sYRi/axQO0b3kM7zB36hVqDEHgCp5aZEajjsx6+daM28hW
         zP8YhYUUsSFyx57tF2BiS0QalQqNJHathf4S7GwwgBe/mjAbsagxXpLt2BFc0BKXuYJo
         FDyQ==
X-Gm-Message-State: APuU4Z+0sfF43G483J73W+QOa9yBfiWSswinHSG/5L3RRLz0FJ9mR158
	Y+X8/O0g5xvb3wH/vptJqHFZqAQ/ztkUVUMWBb00JrTWYYsDdgQGUuNbMBR/MnVitrmAtLYtn1b
	OCdnn3TiZJgK5/auotZ5vjsVOJVGqm10+QwVZIK/kqgA+4mHsDyer1kiOZLmkhjCKVCzk
X-Gm-Gg: AZFdTZeYNB/Qijlq2gUcOxkGeuUAahU3oF2InEOo+GyJ7A6R/htizoqYnovOET2z94f
	IKYoBfzFxZdYvwj5l71ec4ZdqLvixAkPNho8qr6GaW4JV5WROyptQu/4Pdtkkubo4J8kfI5POrX
	Ibua6Ppe1dnJaMW4E/fLbHLwtYH16+WmUZ+q6gOb3OBW+z/ce8ym7fGFTmRzN98Lx14QCK4TWbo
	fazGl1HQB4oNlcc6VvGBSQ2jFsEPGJ6KS7UFWMnkcNyiGejBxBu+od+aOZWBcTJYQNLj+cUt5u3
	qC0SsXpIaCZLbu6LQuOmDjLBpdSz6zx2Fxwzpeci83GebSLW/ji/H3QJ378io7Xnxbl9TGW+Npb
	2QksdbBgu1oA8xDta6/TOqnKzH8xB+bkIrH+06cFvZNNEoWqxTzomgj/e5DhC4XOiBBxEJJ1s5a
	9nY412EWBpNCwr0+VKnentsIGDCPTfEGl/XplUHWlxtzUA462nMGJZevs=
X-Received: by 2002:a05:6a00:a417:b0:892:e080:4ed8 with SMTP id d2e1a72fcca58-8d3c1929d55mr13083874b3a.47.1796215835923;
        Wed, 02 Dec 2026 04:50:35 -0800 (PST)
X-Received: by 2002:a05:6a00:a417:b0:892:e080:4ed8 with SMTP id d2e1a72fcca58-8d3c1929d55mr13083854b3a.47.1796215835466;
        Wed, 02 Dec 2026 04:50:35 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cdfbe269b9sm16048667b3a.20.2026.12.02.04.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:50:35 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2 0/2] dt-bindings: mailbox: Add Seca IPCC and CPUCP mailbox compatibles
Date: Wed,  2 Dec 2026 18:20:28 +0530
Message-ID: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b10141d cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: M2IrLwTGM8znpLt1e8byoNxuYWy-urzF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX2FphS43UbLlA
 Rh8JMB5dVGDdeRvj6EPySMkUR16hAdVWVwZG0S3QvHMDK32w2xA+smPY+xxHtEIfGPjhZl5UEwr
 wn1EPd4D7KE8RUfEDe7m+ch2CNODYss=
X-Proofpoint-ORIG-GUID: M2IrLwTGM8znpLt1e8byoNxuYWy-urzF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX+NrKi3mZ3QMg
 ji+smpHUowFm25hgfb4eLtvHpuOYMxEswRi4SDKOd1Wt5LYDh7rk+OtivHwJyg26hZTOHle/V2l
 m7mNcMhMxXhnNP8dS2MIUAbgqhBeGaG0U4ZJUFEQLUrc5+XtR7p6f0ibHQQpzwpCRC9K2UpNTej
 0HKYqxttsMhmsxs+VeU/F0tiwZZ594ylXC8UOVUuJHXr6rJ8dE5WB8mu55n0LUudRogCHVOYIUM
 JpGwm5SNr5x8DUfJT7Y3IIYtAISUPD0df+lu9Z3FVpOIfP907wCAvPebEdhlPpRMFCoV3f1BMrV
 L1+al4d0hTGFoVr+fhMdkWWelGpM0YR6dL2VXJilRjxFwSu/mWD/ZQS9Afh8qiW5Tum1gjsIQT+
 Nw+umDWt9KTg70UNBQVxx8orlArElYOVrz5VnSSHr1oWzI3HAXKRHdhMDl/vUtcMVFgzlR+1Cih
 5C+qBuyTtVz3GErGXmg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020050

Seca is a Qualcomm automotive SoC. On its SecaAU variant, resources of
several peripherals (clocks, regulators, PHYs, resets) are managed by
firmware and exposed to Linux over SCMI. Those firmware-managed
controllers use qcom,secaau-* compatibles, while blocks managed by
Linux use qcom,seca-*.

Document the IPCC and the CPUCP mailbox on Seca.

The Seca SoC device tree using these compatibles will be posted
separately, once the bindings are in place.

Changes in v2:
- Send the IPCC and CPUCP patches together (Krzysztof)
- Use the qcom-ipcc and qcom,cpucp-mbox subject prefixes

v1: https://lore.kernel.org/r/1a2010d7c4f4ae5d4629d2709157d7d47c20b3ea.1795517600.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/5bfd311f596ea5945b7c2251199d2d0ccff41133.1795517617.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.

Yadu M G (2):
  dt-bindings: mailbox: qcom-ipcc: Document Seca IPCC
  dt-bindings: mailbox: qcom,cpucp-mbox: Document Seca CPUCP mailbox

 Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml | 3 +++
 Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml       | 1 +
 2 files changed, 4 insertions(+)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

