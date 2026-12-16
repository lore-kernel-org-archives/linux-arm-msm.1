Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413553;
	b=1S6BJuZ2HURZKw4TQ0scpBkWVFLsSeuqbQc8lURyG5vg++/zDyBN65N39Lbh79iY3Q1O
	 S+FFDQi5PZ5FiZpbkuEpCVnGE3aIJaEcVWDF2SX5FCtmPE9OZTOLfLiBJaPeXwemzMntt
	 5l0irP5T/821PjzSlIHhCMGej+9ZC0FZPAJs57KCA1JzuxLnp5nI0qxKg7yyaS8mWjrrH
	 6YqYRiB4ktDegnC3LwkZrAKpTf7Q9BZVQJe8i3N7l24OSfL6pF8YVpnoLelvs5uZTBQXF
	 okLzWi+riGQ8CpAB2wNCSg2wRUIYyYFE+LTsw9dLcH8hCzm3G/DrheKgwEXnUq0HOog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UH2mUMkrd5KBx6aeH/NryS8GvHGBZjNFINDZNB7ZzSA=;
	b=GlyqoFWGjf2hHoiXh0RpNM4toW3IV0eMCts42HIaiPBj7L61obbBBeAVI53SCFhYQHZh
	 8aIKb2R0vMFifzttCNzkJIxmx9KXdas1jUhU542TdF0NWBb5nVBEMYE/cobS49R4RMMIp
	 EleA5SYG1farPkDO3Bxu4V8bundzoXAUbh6j6wHF4JtTp0VD53mVmkFmkne3lrSLcg60L
	 /F4adxLAdWt1HDE08iiqxwhxJLF1+iywAZHraOzDO9pN9ky4CCXKkvmAwT6kc+gtt5U60
	 hdR2Zrfs7KEae9Fe4XwWVCKcDeRHp4kaKfdI+Bf6O//uJhP9kWZDksELRpcs0AhhViA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IcjAYNIe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jVVrUZj/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6828C606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6828C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IcjAYNIe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jVVrUZj/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BE2V2459281
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:32:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UH2mUMkrd5KBx6aeH/NryS8GvHGBZjNFINDZNB7ZzSA=; b=IcjAYNIeaK+tt4Vf
	1giZuOaVcMloikH0YgAFQBrQQ6D9MniNMV3sWgjcYUaGaZ6pbrg8/i+ioSZnZIRe
	8xdB1QiKqg6v2EGZZj20n1b7AoMwXN36drv7KrHbf08ZuII2wcWNAEXCx7UiEcGy
	nXA41a/o87iARnEJr2f77aqeg5B/YaJSyaE9AluNLDQAT9TafJRtndj5+DOMfQRB
	3+TArmwX2wHpleZjG0I2fkX/EL69AZBGB3aRSHh93yi6W74KQDmVOf5fzy1CId+9
	IdyXudiY7CJiNbX+7IBUlpOHlt/PgtvVxnjr0Tx133d88LA/Qqrk7NKZCyTHZAmR
	cQTHtQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8v4gj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:32:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b036d5778so48237985a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413539; x=1798018339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UH2mUMkrd5KBx6aeH/NryS8GvHGBZjNFINDZNB7ZzSA=;
        b=jVVrUZj/sOSpTKllfsHNoifB81xQFGVh70Kjm0SVJXRfgQnHXcVWezeMJJoBttbwxw
         bBQSh7gEMKo8N8lmd2JcyoPzfQXVtCEHZmEBzfA+zcSrks6T0g+WkrCEVS0+99LfvWiy
         3qBblvXxfEjUBMxRHD5T1iN8Wc88CrCFsQrMCIjlYo1G2tO2F1KxgrkbZ1q8C6jhsAnF
         XpiXkwv/b6kDxvACqGzfBXvHuZYtH/iazDwvF5i5UnApQ+cxlqvWBpckeGJv1giAyGT/
         9NDwRwqCOs1xC1zMASes8pjx6+n7H+COIsrHeVCbqeZ0llfcNxwMnZrnHCaEPNUgi+ua
         bIjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413539; x=1798018339;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UH2mUMkrd5KBx6aeH/NryS8GvHGBZjNFINDZNB7ZzSA=;
        b=lLp7DHr/BGJYO1tS960n/M2+MStGldx7r8dZtZFdfRg3c9nKWPMbs7ngc6M08km4oW
         a1YJXES35icKHEeGbQJDhk5Ah7oHcFIgO0eLArpdlbFoXvDafPy8Z9pqkvz1hpEY3Tfj
         LVwgFF2kEpTTFA+7SGc3Z+7ZmMnX4As7CLL0j+/ReTS1sdnHkNSx33NMVwAvGRd5sVtq
         y6Dz5nCYFNM4ozHwNLoDdp1KoERrCR2sqULxVi7IEBQrr8+Gwe4Aj71EJzr2wTai8Qp1
         vYfTT4k90FN5751Kjuf0+v7911r4EkCxLIRxXOEwVPqPq0Kfv35y9VH1OtbeFW1hBAzJ
         rwFA==
X-Gm-Message-State: AB4q+uFuFy33HAl5GQ4UPK+eS7uIohvMmKsOENxrOxV6but26Yem1N6g
	pCBoDFPu0Lz7WHlTtuZ6bKS5E9/1ok+xBFWtw30N9g+vPYtaYuzRulxm/0I893FTMFKiwZC92BA
	GzTNnLeUS4sKU9lkF0UYGi7ln1TnUd6ic0dJuUfHP0IJM2r44RlYOKi6HkdmJOs2NI1RosVAKIO
	ny
X-Gm-Gg: AZFdTZfuXjUqTUhyiajqHnTNLGBFuhjG2kY5iQUb627q8UzIORVb/bGl4/xaxHvodbD
	TUqlco+XdLWxASlbegv8niafyBJH6w2wihQ1WuwM4W680n+tCJ12f44HU4YGZJ2IoVrvc6NaaOp
	HEzSWp44BbET9qMVQOHIy21ZMWPhzZFSVjvgfNTUhH34/WX2baqQQ3/CE7Gfg4ODultp0Ar6mwE
	pOT91QMKcebnRYXpWyin+O4VC93AtMPnqkpMao5vPPn+zFm3tsm8C55jetHBBRyaHMso4aS3Zc0
	sq6gIcYBhKxwqn5vOMWWbGyDgeoousAq/nrFdLFQaTSiz4Y3FWXOBKeqp/bd+Btdy9B81B/lOnq
	gca4bP0z5C6pcG+fexI5Xpa8zL+5cUmGQTtLw5vM5lB/AVKKhV3WsHxil8PWI+24mwPUJhwchZ3
	og9l22aw==
X-Received: by 2002:a05:620a:4041:b0:94e:2680:b669 with SMTP id af79cd13be357-94e2680b7fbmr13191785a.3.1797413538777;
        Wed, 16 Dec 2026 01:32:18 -0800 (PST)
X-Received: by 2002:a05:620a:4041:b0:94e:2680:b669 with SMTP id af79cd13be357-94e2680b7fbmr13186685a.3.1797413538304;
        Wed, 16 Dec 2026 01:32:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm898614a12.10.2026.12.16.01.32.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:32:17 -0800 (PST)
Message-ID: <d19f0e7b-90b9-49af-a0e7-cca82fdaf454@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:32:15 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 08/18] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-8-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-8-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b225aa3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=_BKhPYrBdyKleTogyrAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: nLYWiLBaNbMHdySm29kVNNaXBAxJ_QOC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX5HGLvehJac9j
 qB1VirxIpnK17EqkHRPIQQZFlCiE6RvqK0VH1z4m5W4tLrF95v1kHR2pxWXwnhQqIrufUGQVAMa
 cZkyXp7QMqRnkVsKY2triP0Ye/mAiR4=
X-Proofpoint-ORIG-GUID: nLYWiLBaNbMHdySm29kVNNaXBAxJ_QOC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXyOuK9ZIMZHIV
 AscvGufan6iQJv2HLibcuET+abPqDuN7zt2JOVyq+G4oUsQ1gT6UWx5p9RcZg78OOVml3CZykVf
 myPjDyOyC8hTDNx3i/FIEiGPnRNYn+OoG02QB32ZcBwiDJdDGt3yb90Xe7oUniIkuMKCHqa+oqZ
 WbCZByUppZG9JuQsjEFiXSCrO13iOzbE9iF7GpMWQ7fsuPSdfYhGxkuPOBN0ywoW6YEz12NIXAe
 zMsdANTMOn3sX8aYQqmiEir2Ijmc26etTOyzK2oG2rceteIoRNBOgjLvMYwrd64JimfcxdVL4qF
 lr+Al45NG5V93+cx13Gr8TfuFVvvhlmMkSDWLAbPaQlHqMtkuPj1l/5poVM2gUxZUS5tP9FQIEe
 YNyDVyuL090p4JyzoB8zRFc8Ye0jlFPIY5gfVykrOYGELamDu7hglqZXFL2QvHckGyllYLnpulT
 uG1Of67ohA11Y1hmUjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160037

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
> GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
> drops the override enable that was set just before it, and since the
> switch to FIELD_PREP() the equalization value is also programmed one
> bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
> override disabled.
> 
> TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
> for a field at [13:7]. It is harmless as the amplitude at [6:0] is
> written afterwards, but fix it along with the RX_EQ one and use
> FIELD_PREP() for both.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
