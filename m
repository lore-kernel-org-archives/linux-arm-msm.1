Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413377;
	b=D/g82lYjH5QE03z4RL06G2J9y2lMOuXwY4LHxwFpzoV4vj8wX5D9ceWPM8ICHtVlGGPT
	 AliDeaY6p5LAr+9ygpP7EQ5Rr1fFEGrC9iGIPPG/cnzRyfAgb3CQhUBWboT6ji6miExil
	 e2zjh7cGtp8bn30qB5wuMDV9ffoqYXA46lAdn/tgeKemTTZbiEeTRSHpD6eoXcC3hJliH
	 l4oewTMRrDrWLNqdbePg3WfSadzmxiW5RBgjh0wO7gqp6CzOqITKX3kFlIcQBs6vBsvJC
	 VrG+7Tqm/wqikhQN5qYluYYl6fU1joXZuehBj/pDh2Q+3ZZ1UAoxT3KYAPr6ofYnzxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413377;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kXeCOV24dg7BfX9/XTeM+T8AWnRxhuXeJA/iGIqWJ6U=;
	b=NW1NbBQAuPz0XUlniCqmt3vGuE/MHcXNPrCmJFMtxdvvzq7KB/iOzxGefoXAhalKmisv
	 AlyfjCXrjeK4DZPJvWGAyXSGovB6BtPfPjR2EWi8PlZAG6XXF5EMkuD1RSx0JpAP49iTL
	 Qp6aVYf7buEqJe2DeZI/+lTSUOD7czIrObfRLxyzH9HPqzkdyb4qcvJSNCDNkTN48d9LR
	 V/ARTG9f8qxbt1jP+zaIiniGFnqA/T1yY41RDGcPmkB4Kst7QWcXH6PAw/RY4uxMYLqdY
	 Ncz4HCf5Jq7r7b5CLwzJ+pK9QPipFQUXoIvidYobKiPe5O1OqIcIkAqMsfZGsqQNh1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTvvM25q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXx0DbVp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210E6606A329
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210E6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NTvvM25q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXx0DbVp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BEMZ2459290
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kXeCOV24dg7BfX9/XTeM+T8AWnRxhuXeJA/iGIqWJ6U=; b=NTvvM25qR2kc4F3f
	WB5HzZcT/UuHUaBCmXcw3kffX+DqATMC69qO13cv8vj8WFhjQHUtH80puEThzxbs
	VS2kfY3kMb6zGphB4ffHOEtjYUHAfITySYXuq+drZGAeAPYTK4v+2rxcAOp/KlOE
	QLm7ihZxBbto8HzsduCkStq72yPi27WIQt9uFUFuwzXt48K+4MnyaPybVgVpZNL9
	3y25pSu+gOixc2yO2/TtnmZWg4ps0ZHp8cMCBWQUfa2oij47NEO2uGW42PaCN47R
	i0GhFaqaZQzc6Ae+W5jnkCxNXBKUUd+jJ8fE50nygn+ZWXkkdneeGcf1rbz0IrKi
	/TSGHw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8v3ys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:29:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-530cd3dff25so2614161cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413374; x=1798018174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kXeCOV24dg7BfX9/XTeM+T8AWnRxhuXeJA/iGIqWJ6U=;
        b=VXx0DbVpfIMVBOmN3HDEjNBzh3FMYR8ugcwtT0EsRoP1/SOx8pbAFjkHl1gWj8pLeU
         wCUxdugfxwaW1PxnwbMhaJoQ+NlKRrY1mrRDko6jwUmvILMiLCUHPRgBN8vtOnD3X9j3
         e2geG/EqXUDz1LXP+6mhlc5dvYcJ+4sZYGwlOPVxX2+FB9js5ZkyFO+P9mZE4oF4ZAwg
         zvCPN0XL8D1Vm5OYaXCXI8/rJPFXq5i+L7ah2KKT4U2B8q92IEr77oFB5FM78RVq10Gu
         sHv4wSkZloJTTw6K+HsZmmgcbxk542f3EHSjFRxr73A6bvGv3i9Id3DutrfIT1F3y2Ev
         IPGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413374; x=1798018174;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kXeCOV24dg7BfX9/XTeM+T8AWnRxhuXeJA/iGIqWJ6U=;
        b=Ui4p8vs3l60JmKQEVcUB/4Hl8TE6v1Z7K+GNjYqGz1J0delBblb0jVwi0JoSB+QqXV
         10Bj8otdfWcHR82LlapOwRS7LdBxuAoENyEplVtJrzU3GGAsqVP2suzGLAxQ59xdM1lN
         uU84rqAvUJ6m1k4oZUbFhnRcNqPwfZ5rClMtShaqMBgFCF3Uu6l0poI9F5KOc2pjWwMx
         74/J11g+EB11/1640U+iwDoRR2+nDtMDkF/Q4uZF2wXVVvayHfp6rcnR7VAgD/1Df5bx
         fYpujVptVcNtfjZUnXDzRfNtF6JA56CGnduJNaf6gC27tQ0LwfySczyYyZnPQZ9yaGJP
         bt6Q==
X-Gm-Message-State: AB4q+uHTOK8LLMkwkYH1SXAhXc9uZtPodKiwPUZAvffwAAGPwBbXNGpi
	3XNmTlKyE0509nmn9usREF59NbkmXsmNMhapXWE97BwCKxftZBTQlOL6y431Aw8C7ifuNDhwyCC
	4RRxj3gT1P80x7RJl4aAwz1lMPWKA4efIIqq2kqTG1S61vF2usthOyjTI0wreA4yPkV21
X-Gm-Gg: AZFdTZciwlT68707Qlk9s55aK+UL2olhcuYEAcAJ3FyAGrpbitp7JwJwa21s5bb0FFJ
	Ea1mDF5j/f/rpFsxlE44M0JLNUBrLuTxEe2+p/3wfG4B/uyT8h1R/7h9mvlsLB8ziYKA9W00WId
	KD1Sid0Tf3bhEECPU6m+49WAtYaYsFNgcmbGmlKB+WQ2wDr8Tm3Tk+Ml58TuwFyJUP/TIKPlgSd
	BwhaEVE8nV/mCEAqyy16W/aVHR5PqXgFas3DXBYxDFCqtF7bf3y/99HpxFYKe+QqX5XNrEvPOVr
	tgRxwEFfeS0k8712iTeF51R0gqHZYeKrihCkLqz+bfIX4TrT9gaBNz/BOEzh6RgGn75wqk9KocX
	Kty6aaw5J4H/YICZ1Rf44yv4lKi5tygsYo8jEf928PREXl7F+EOgagvc3fDsIi5pbxe3Ii5lYB3
	COg+TwRA==
X-Received: by 2002:a05:622a:8595:b0:560:25fb:d98a with SMTP id d75a77b69052e-5603dcf0b77mr41199021cf.2.1797413374310;
        Wed, 16 Dec 2026 01:29:34 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:560:25fb:d98a with SMTP id d75a77b69052e-5603dcf0b77mr41198611cf.2.1797413373799;
        Wed, 16 Dec 2026 01:29:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb2c0bsm62338766b.45.2026.12.16.01.29.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:29:33 -0800 (PST)
Message-ID: <996f158a-8cf4-4732-b5dc-1fc546926ce6@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:29:29 +0100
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
Subject: Re: [PATCH v3 06/18] phy: qcom-ipq806x-usb: power down the SS PHY on
 exit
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
 <20261216-msm8974-usb3-v3-6-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-6-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2259fe cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=7qSxeczm7Lfxqn2MbEYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: ERy0lZ3vHmGmtppa-uKLORYF--TxBZ8R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX5huQRDVKZmdM
 vLKu7DEuKtAu4yZycPm+3nUcb4w3YlXdpPf7yM+s7McMG8SrOAhlG29Q7uGdLmzua85qExJoeqe
 Xjj3nN+VgrNuGsWP8hPW1GDoyJjNkcg=
X-Proofpoint-ORIG-GUID: ERy0lZ3vHmGmtppa-uKLORYF--TxBZ8R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX8pCQEztGxtgA
 RDhQL4yEKlIoi8fAwld8bnD77KmqD3vlrGlDIr+F8H3ukhmJoKaH4Bw7dIqxf0eAndU5xu4EX8b
 P1XzX4D8GPRz03DYk+m194Q1s1s8mzf5hHnAwJIkli6u1WM+CpiCMfO2xhDpE4Z4rINTUd4m80C
 TtRIQHZNSjAinTwydZ0zwiuL9wVU7jwZijUbqhFeXN6GKBLZY4282nMKVZmy0aSdVYxL1BKmZdU
 t8KAMAqUw26s+tOhxnnbRXvZBeesK0gLABg53ivCM684GovSQfTSvu9Ox8IKG6z73b7Ec6r0zz5
 JZBo2rzvZH9tMo6PRUEnBRLqaCZvZPjQxJH9WBR/RxDZbTeT8M513B5dUL5oWyoI3WBbfvmx4Og
 +zqJWWx7zyF9BOOU970KgnCSVdJxvFUCBbhmokKWDrth/3kT30VmTkUSCMiHiQhc3vRfdYdkfpy
 hRV5FbBI5+f16qy9yIg==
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
> The SS PHY exit sequence is meant to put the PHY into retention by
> setting TEST_POWERDOWN in SS_PHY_CTRL, but it clears the bit instead,
> leaving the PHY powered.
> 
> Set the bit on exit, as intended, and clear it again on init, so that
> the PHY comes out of retention when it is initialized again.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
