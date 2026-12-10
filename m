Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892232;
	b=DtAmnx1zuPQ1zuiwZyxx9qkJCyXU42jPl+Bhvb771vpl+Ex3tgHHTnUtx8pfedJTrUOW
	 tzODyxyytHeTnoFPmSCknMocT0RwalakFBdKYRghDR23PGkI/aeohFaf7mkxrp4bBztrY
	 2cwgrZs9kLMTTO4wdoHqptKftS4gpGagtHpAl1PsmnTJamlO89FxckEa2Y8Z1Noisq8wj
	 hdR6W5RtXsS2rluoYMI4dgbrHqUdy8bioWlxB+A8+hI933iqfPVi7tR9pLYUe2dIT22xl
	 nLMwa0bOY4wofaFy5Jf0BXkHw95MMPUcw3HiEeRE5JUlsquPBmPkGLri4bnfdZG9Eeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6fq/uETzw1EN+9SPIUfw6bptOCog7IaYkosN5QINHuY=;
	b=A6VHj6fqcCu1x4J/gmZG+glm7W0KG8mzbO1qDAvCgTz8yV4hPEC1NlxM60yT9ndrl1Jq
	 b4NIXnvwfH0YeYzuZ4/20lCEXQdEwjOvGtq2l756EGBsf/pByo/JgQsYNZJ1SOT9ATgUE
	 6b9Y/snNnCwXkLg1u8KBUUXuApVl7LwgnPQLhVwZZuKNbyKuZhSSlqr8xxvp93uFKoIpq
	 oGIH4WblWf0hR+87gSlUBX25D8mnmo5ZmgiCQQGv2253uhga4bUwO+ZDQh1B9gxSnd7Eo
	 fiFPSMdQit6rS5kYFE4q/j/BTz/mbyh/hXlPn+Y+xd43dmJWVZ/A14dPS3tOCLPrWlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SWuy3HVi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dqi0ciHN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3560606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3560606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SWuy3HVi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dqi0ciHN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5gom9213307
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:43:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6fq/uETzw1EN+9SPIUfw6bptOCog7IaYkosN5QINHuY=; b=SWuy3HVikZ4bcTRX
	WT/3RjWAMb8H2RdZZJ9FsAQM5zsJ+U45jmUUzDtWvhyncnEs5O/B41H694C2S36n
	tWYDJJMl+6RyRfL0CU9TPNKlTqHhJlJmNUX226GpWvONgp0RWfFUK3uM5J75giq0
	/4in/UlE/OhlozPl0nfXpTgJN6TYipLXIR3Y3rN/j39fVtA6PYEhzA6MhUpexndq
	uS9Uih8TQAM/EK9roeioAEIhIxQ01nrIuu3i4m/nrZjIwQQxLa+n0yw2dZie9T09
	CZlkCkWwbqltufpvdcM7kjBN+GnUB6I7veAvHyo45nJ5rEENmWPhdpH1w9WNDXs6
	p+nPZw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqkv4c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:43:50 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db2b6d1803so1520316137.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 00:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796892230; x=1797497030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6fq/uETzw1EN+9SPIUfw6bptOCog7IaYkosN5QINHuY=;
        b=dqi0ciHNSloxJ4+7PCt4sE7AcuF7tjOvJE917xdh9CYHQ249v4IdgOVdSEKvdO9+0F
         T5rzD9zqw0A0r/0k/zFTzUQsxsogyh2k7ArMQYeU+Mz7NtvYiCjQGkQenAI9FLvlL8r7
         qNGRrLJd7x6JM1g10hk/0h6tuJ70Q2y4216YTRv62kS7EEEdKDNzCwTfgCBkUkZ3bB+P
         FvBF/T1nJOiqGR0nGj/RAewkjGyDmS+9fTx7OaAFjOe62UgTi2NiOpjtI4smuwGB0pMd
         DWNT0yatOCwR3UsZPg7XRfx3ydjogKMg+0L5vic9O7O7V5uRp+rmW5mnY/FwZurCbMtH
         1wRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892230; x=1797497030;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6fq/uETzw1EN+9SPIUfw6bptOCog7IaYkosN5QINHuY=;
        b=B7W91uaNA7U1GRJcq3g9LBAobq3Ow02JJhhvsI+2BJvmi7WDcG/csBjEIuj1GJrQb3
         pMwRRSPCTH1/3LO/TGlPpiAePtVSkts/7MkHfXJv7f42INaytG7VVnxKIpXqYGF+oc59
         ehpxP4mLhvPEoTPqLJxpotSxHrC3s3+xbPxe4CvmH70MOyMbHgao1a91uU0DIi4TkjL1
         USTSFRqouRkkADa7jyUXxagEX3WxLAM22I8ppg8cSKXEj0ZouhVrkIuy+aBdu6YujNIn
         8zL6STNOiNQL+l3mGht+3PJeLgrlPqWxKJ9qtn8b1AzEeQem+4wZHMXD4HlJCQyI6HqO
         HXrQ==
X-Forwarded-Encrypted: i=1; AL+hErHBv3kJQR3xfe+5mW+h1ctR1lsWpHY1QU1E75xtx+GlXPxCi4V+bOp+QpoVkDPVOBRDhLidFjj6ta/mMsVM@vger.kernel.org
X-Gm-Message-State: AB4q+uFXjPZu9R55CFwqkLdPmEhSgQrx/FvF5q1Mg4ce8k8zWl58iAbx
	VdaiqZpKKs6sbTTZ2nbH9OcmJRRMlD/9iQpVOOyzSNfItDCxGDH+bJ5ETXb7OZ7vQe6QbPwJd1h
	3tfXtwO09H08J+FuEpyt1QezZe+w3gLWcH+2dvM6x/3YY6NYnZCcXYl2IKRtYYygO48jw
X-Gm-Gg: AZFdTZdl+pVPw/aOWBpK9Yn2PxduSMh0ezb1yK59zsTP8VHXtd6r/BiZX0iObUV8wf8
	cQVjrc1nb8+zg2MlxSBJJVvGZ43ICJ9NMAaRXo2ETOe9W0fipC3OVeeMif/sk1yOjE+gD11bLoQ
	7W/WEvyLd7Yr+aS3dVrFBRgeA/mmt21Dx+0ZBykjUt1crJ3eDAQdikqLmN50MAIhR/Yd8i6tdij
	10zryF7DhCP1Z2W5i5dBnV0uPCICPmSbPD+fjQiTm8zBrfHsKhlDLZn7Fxlj2p5KF6K9VdGr0v7
	C5hjZoPJesi/5A99+mCiVnAJauKOgAGX9UobFjvAZQ0xd1wnycXhpIFVanru9w+AcD1nca7LtDr
	ghff18w2pAJ2Vo0w1SnLfKf+7OIAlCEoy9/3xpCgL2hyB5jMNPFX+7m1gMF2p9ovocxviv8MRpw
	bvBGL1xMIgiCVwNu5jgYhw1baUZR6moGHfNt6ghnKfCvUH3CqBmFqHxDUAEt81kA==
X-Received: by 2002:a05:6102:6046:b0:7db:278e:4fbd with SMTP id ada2fe7eead31-7db48acc012mr2812027137.5.1796892229690;
        Thu, 10 Dec 2026 00:43:49 -0800 (PST)
X-Received: by 2002:a05:6102:6046:b0:7db:278e:4fbd with SMTP id ada2fe7eead31-7db48acc012mr2812010137.5.1796892229188;
        Thu, 10 Dec 2026 00:43:49 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0290061b6sm11263415f8f.34.2026.12.10.00.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:43:48 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 0/2] arm64: qcom: enable SM8650 audio without ADSP firmware
Date: Thu, 10 Dec 2026 09:43:46 +0100
Message-ID: <179689222356.5619.12843336572649950576.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
References: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a6646 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=D4TOP7XPNwe_fmy5UYQA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: 1lJiefsx4fFTKLzT9p3Pmv0LQVjgUpJp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX3SVgAoeeBe7y
 9cJBTN8jWJiqzMTZptaoMtyXNaeE7+Jv+uIp7YsztddbTMYgrIvgC5mbB4se81EVqUSbADK5YQF
 /Tvg020WyJTUNP4YGGs1ltm+DLN1Dsc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX28JypHaXHzIP
 cNXqnkSe2X2cgksRMRRZcruKcVNq60TL3XiuO4BgP/urQ12cK/cpCT76I3xteLpG5L2GMyyro9F
 g7MX7iTcbDovVyEYzjKA3kKfmzpNf8pWVq6bdz/b98Y/tkKjj9KhtX2ysjW/Ghp2iOFQIQwd2i2
 Y/3N9FUG0UQXi/1fZQ0BDf8Ujpa2kXk4ScMZNzVRbCu0MS480bg1SvdPPWvay+wNGjzYLarxo++
 gjzA2ho2acK0ZdWmfL5BXpuUdxBPpb/57o6y78AghI5D6Gk8gygvoyywS9eIR6Z/cAzbOkqnhq+
 Pz7Bvb7h2iJIYt9tWMU3fiQGv7MtzFmcHq7MV199PoPFjEFc96uaogwBB8sX8cT8pT4teYrVlTT
 9gD7FoDY9inU+GP6pax1eWpcg39jitrr6glhX7uIjkY6sCCpScz6dCDgXEa/e7cSn8glBvdOul2
 iq2oUFs+ECBtAyGK6Ug==
X-Proofpoint-ORIG-GUID: 1lJiefsx4fFTKLzT9p3Pmv0LQVjgUpJp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100034


On Wed, 09 Dec 2026 16:32:41 +0100, Neil Armstrong wrote:
> This patchset is part of a serie adding the necessary plumbing to
> drive the SM8650 audio interfaces directly from Linux.
> This is required for boards like the Valve Deckard that boot Linux at EL2
> without the ADSP audio firmware, meaning the audio interfaces must be driven
> directly by the application processor through lpass-cpu.
> 
> This patchset is forked from the monoliothic v1 at [1].
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domains when ADSP is not used
      https://git.kernel.org/brgl/c/b20d97d56764a935021aaa828d42586c28c08b16
[2/2] pinctrl: qcom: lpass-lpi: attach all the power domains
      https://git.kernel.org/brgl/c/d84438ebdf34306bd1a2936485abacce078f8a8d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
