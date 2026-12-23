Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996872;
	b=eiRpQ8W92RNHODluzqSHHsFC6qyA6Su1RsAT44fLTomJxoossVxxESG40PWQBlK51ObL
	 NFsmUBnBi/S4waxC2E2uL8YIhIBBh3VSIujIIO2Ktnj5ZxvON+lHCjN7Te8VyxoLY8SQS
	 n/D1xNTygmflBCP/VjSz5otW6TtcXPosDt+P48c8hMRlUO8dZOAcDa7Zf3C3eISCbnjg1
	 sVBLvphIwulAQg1XWo3979l+XABcm0jouJZIC7Z375Py1KxY9Nq5OiPYzJV9enV1eQsGP
	 yPB68MCtHuGV88UpuFopgX5hKQ/TIg84VL7UK8zt+C5Vke8hL4bzqf188wa6L++/3UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eg41LCSDPLKCVOWYBOnsAOonKN9IL9aCCGwkMK4WFzo=;
	b=CFepUbH+8l2eIUcQDcS4VzpVXDcyfkfmT3t5I1ROeDw5GQfwflaNmUOxtsINumwXEwEw
	 AMhkry8gwr9Mxfqippnb37zz0P73NI6mmQkk75QEMTzmD5bl6bqGpcgMOg2LMy4sZrrPc
	 br/B00mPsf01BrO92HjhGBw6jnk+cLbD2Dc4imOfLgSfuJdN2P87870DtF2HoUrKuVOck
	 I0P/HliGxZU+73lH17vguu/nd+Zp65KIxwUU8XHsR6dR5UbiHYZX2xFAjBwvPrGTz7Qvp
	 eJFigC1RCHZ5iVLF+ZLNRuhTlgxYOOnmMOCyek26BSKitfwiS37UkSU0BYb08FJe8Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IzuRDLVk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VL1dhBgJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6833606A339
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6833606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IzuRDLVk;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VL1dhBgJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0kXdW4111406
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:34:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=eg41LCSDPLKCVOWYBOnsAOonKN9IL9aCCGwkMK4WFzo=; b=Iz
	uRDLVkQcH0KIk7IrP3Y9CmbKXXjFywz1HPU6NRgt36wYW1WyYjUbUO7EnMpxgFTv
	zzLQpArfmMsEj01yOaKFXjhVr8QmykcEuP8JX7IhZ6lygZA+ShJhqY7ztDeTWN2/
	3Fb1BEDtTEqxokgyfd2FsTJo7hPUeMooH+LE11LYh7tSIhsgoe1ZFntIGY4QY8bj
	Hl0A5kBxJNoQO40jc6BPMHgc2kDrIXuxCPxHxEQPGpEpdVzTWRwmKxPUGlImkObp
	uxDkVEeEbaOwwr1on7pPnmaLwT2dqD92oDxk2zdjvQzNofAr8JkFrCRs2zrOZ5+S
	eINiZb4IwAI2Iw3tP/aA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj2be6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:34:30 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b9131a483aso21280697b3.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 19:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797996869; x=1798601669; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eg41LCSDPLKCVOWYBOnsAOonKN9IL9aCCGwkMK4WFzo=;
        b=VL1dhBgJbT4HQahr0J5APZ+iG7KI9kkp1LX4LVrd3wJ/G8paQCa9ZU7VBwP1cwqX6T
         /gIij1NnLPf/ep9qNDHNXnwy+RVdLjiBcXnNnkK/R33lMj/Koi3NgUoeDjY2oBrueqji
         Z2U1kxZI5z0E4k357DjwKNwEUJTNhJrZ443pymIOtm0MIuoW3Gx6AaUoffz7CyOYFVfE
         BzQ26YGZxFCuoS3d8oHv7iYdTNsLoJuxUTwPnwnN7jSoUWMRnXZb5kF/net/Qhndpvos
         pq+y+VuwERuoe/Xh30S638a8f5g2XG5sariYC/bhqN8NNQ5DUdT0dvQIy3mLhfpuGIFw
         i6TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996869; x=1798601669;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eg41LCSDPLKCVOWYBOnsAOonKN9IL9aCCGwkMK4WFzo=;
        b=s5SRKA4XLSmSviJyfemyrGSC4ObsFyTb5MJKkCvi63gojkdJeQ1r3zCiZXcYAANvyr
         tt1B98+/lASN019KS4eJNJRqPl59n68370wz1NDChu5MNXj0A0ceRpis+ClnwsMWcADk
         DkslODFoLcn8/GoBo0PxvQjjYaTNU09QEJSqB5KTez4X2y9CvYv+UNib1AydZW8rp47G
         pM8sgTMvGFbBItG63ln/PO7PkRUt3oeCAITEh8kdBRXubyTgjDUQZnB9YbMDbxijBpKh
         +B5ozd3f4gY9UE7qjUEsVl9RPr75PNBSuD4VAewC8QZc1c/HmYfiVN1aUzixO+Mr0aMs
         mtSQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ9BWVpMLHFiHLNm1Jf0pgOwAQJHpR0xrJvSds7MezIAuBO4xksm48Pteju+M7EUNbmSpxiv3pbDG9f49c@vger.kernel.org
X-Gm-Message-State: AB4q+uFnfriVi1m9POTCFBCf8+cRpDYiHPNT7WKY1REv80jIQKxCd9HA
	wPLc2XOaP9r1tmKPiXCAE7ND18QgHMMbFrrrkANykAB2z2sqlgl10BM5WU1xGJ61RRbENAbVOE0
	uwsBPCv6Wq9aUrNiOz4H4kVkg7lVP2FyMSIpRkPT+9buQKV1DcW96sWX2jpOBhu7hh7py
X-Gm-Gg: AZFdTZfM6pbSUG0+I2LC6r9Jf6bW/vKEUKGZcwPHXH9D13fXGjXBJ815XfBshQ5IV4/
	niLfgIrpvW2g758OB/+VPwrBQ7Ix2YUelGQeBN2B8xj5Jl0JoTCzZOxKvWeB9XlaCFPHom0kaO/
	MVhGPz9UbJGRBnfIRffihMu78yhgYRmDjg0d4hUvOFWen476rriOnZR3DBo5tJ1nUZ2id/+9OJO
	yT+fmz2E/zL9ZR1Z+NcXNPfy8HhR9rya4o9QCAb1pQfWaZHBorHKRn1c1zxGJaiZTlmMk5SIqNi
	DiN8h8wzYlmiCKcAw/IJp3pMe/TkBtsf4LL4Uw2tQtptwrtMT9RSrkJ3hAESUcqSwIoz9Glei0G
	c8YpgqkW4S1El5c2Ui7UUShPAxDruzV/MiQUHXUBi0H7nTMYczZieEZrOnf9Ilc7Sox4nVcVtVt
	tUy6+j8/8HAIfTP7OiVPQ0PDM8pzJzMlNohH+TT98X5y56qo6BdDEu+Iw=
X-Received: by 2002:a05:690e:1488:b0:682:1d76:e858 with SMTP id 956f58d0204a3-6821d76f48amr721238d50.74.1797996869304;
        Tue, 22 Dec 2026 19:34:29 -0800 (PST)
X-Received: by 2002:a05:690e:1488:b0:682:1d76:e858 with SMTP id 956f58d0204a3-6821d76f48amr721220d50.74.1797996868769;
        Tue, 22 Dec 2026 19:34:28 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a5ff0sm5012461d50.4.2026.12.22.19.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:34:28 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 0/3] phy: qcom: qmp-pcie: Add vdda-qref supply for Nord PCIe PHY
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:34:27 -0500
Message-ID: <179799686729.33362.13800699289377438563@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b4146 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=v90EuWOTxZkzZNTN5RMA:9
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: viKT4ZPG7ay9ZzhjqgDxpbyD03exg8Ry
X-Proofpoint-ORIG-GUID: viKT4ZPG7ay9ZzhjqgDxpbyD03exg8Ry
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxMSBTYWx0ZWRfXyRwdu+FDNWcb
 l+aDvRECNskP28DeEz1fay4P49VMjrbhXhfX1Cc1X6/vhnfQcZBqRO7M76gIjVVvLVIle6NwiPG
 PfL6DKDYqTytRcNNmAwuUEGEEqEfEec=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxMSBTYWx0ZWRfX/9NYv3M/Ym2F
 nSg/jWhhp1PiKHBZxsunVUPPQlCVJRk0nTOivKiPs3px8fODlNxQqF+dpTIDxmjJUPmhxLzO6A+
 krJmIrRPeVbpIp4vINmBZJ9HBlXJbkJyUZbYerYcfodZYliOINWo7EPYLk9/898tK4c2H1y5GwT
 u5MoclY8WCOyNdB+2Ay/i7kCxGTtUsq9Hh0IfCmvWku3PpxTEnRyl4cuZGQLlbZx4J1CFooR/E+
 rh6c4qu6oO6juYmEJGm2L5KPnZ4UDqJSLmMEiZ1y1pyywb6dQxLNx3SkRlJfCYCrDG4/HruJHr0
 o7uSxIb+cRH5/0sfZ5KxfDK/DX+0MIB5Iw4NUarrhHF0HKyiqRyPdXmQ/AGthxAUYTIUblPDiHU
 JN8Op/nnmLZRgEHqIZgyp/SJ6GVFHpjMtJ6AJYjoSipTmoYizBvkmQW0+RfeHdt0lD9VPL8pLyZ
 QCb40s64IBoWfU8JXLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230011
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

On Tue, Dec 22, 2026 at 02:21:16PM +0530, Hariharan Sreedhar wrote:

[...]

>   separate from the per-port PHY and PLL supplies. The supply is currently
>   neither described nor voted for, so the refclk is generated only if the
>   bootloader happened to leave QREF powered.

This missing vote also breaks s2idle on the Ride Embedded board. PCIe1
to PCIe3 bring vreg_l2e_0p9 back up through vdda-pll, while PCIe0 uses
vreg_l1e_0p9 and doesn't. If PCIe0 resumes first there is no refclk and
the board hangs:

  qcom-qmp-pcie-multiphy 1b00000.phy: PHY power on timed-out (port_a): -110
  qcom-pcie 1b80000.pci: PM: failed to resume noirq: error -110

Resume order follows probe order, so not every boot hits this. The other
posted fix ("Fix missing shared vdda-phy-a/vdda-pll-a votes on Nord")
doesn't help here.

I tested patches 2 and 3 on next-20261221 on top of that fix, with PCIe0
forced to resume first. Without patch 3 the first suspend hangs (4 of 4
boots on two boards); with it, 4 of 4 resume.

Krzysztof noted the supply is in the wrong place. Nord already has
TCSR_PCIE_CLKREF_EN in its TCSR clock controller, so it could go there
like the QREF supplies in qcom,glymur-tcsr.yaml. Happy to run the same
test on v2.
