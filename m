Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639733;
	b=C48SQ55CwPwzwzJoq/bPV8ZvM7lmTXWQKU0PgH0CzgNc2+y1lKyvEGqo0DLm05OeNP6c
	 Qfcn3Ui25T5KEhh3HQAI6vlYqrhef3le84valcgP4yUveeX9N/TFC66nq9crnJ8uVOuDh
	 6NpRYeBB2JxCnT/u9Hhq29RtCMRvHMY/F7PjfLrpzzerh21oWo8c7o5Pezsaxo08syss9
	 GkTZUw+/YmwAg5bCdxl73linQxO7T4Ln4o4CG2R1lgJaQJZyu7d1uMb3YOgw2PNpsn+Tc
	 lmy9QQqgKAaMcxAToZqGEKXiMe7zKYcThIJqeMX0GxdcbdQDe3gvdfDV0w1OK+Y5x3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8nYFa+hbE8gzRGbeDWCRGn1UEGa3I1gzMGN3lp5uN7U=;
	b=uOe7WxxuJijjKx8A0QVuj3nRPsSDcGP5mHm6UQWH6c3XDTAmqXZc1+e6HF4cBeAcW9cK
	 Xx4IS26xp9TkJk1CZYMR0d0MIfe9DFQfJfqCWz0BNrKqZCWTtxDHBF+VyStVGUm9TMtxc
	 2+cyJ5w5hBWp2/bC6jSnLxQ6p352FB+H382xW5VyUXWc8jD/ghvC2AbVxBmKSbV0NP+YU
	 ND9YuEBeoOnis0+gsiGNMs+PCUxtkiIr4XCsPdWTc/2uqFOMAxQPkIYaFKvNiRFsDLvqg
	 7KMBy1mpQORivMTr/jaMEVhNEDxux1q8p+vjDBNo4rk2zu+Qbk0He05uYbElEkStP6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H+35lIXS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LdQctjhj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD33606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD33606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H+35lIXS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LdQctjhj
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ5qp3048077
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:35:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8nYFa+hbE8gzRGbeDWCRGn1UEGa3I1gzMGN3lp5uN7U=; b=H+35lIXSV1Vet824
	eub7X3YBP4vljtFxWVxEdkTVx6bHrn+aNa5FFFlZLN6xuPJihZ88/Pb+56kaGdhr
	tWtEWEa324oi0o4RnAA0W9kJ6lvkmpTCdYEXRy3f7P/W5kHqMAZeYhbYXJCe2zBH
	6fghrbPYMEYlZ392zHGX8bndNVOoFNpEizYPQyIOWoyFeu9O+VPEjOGK7this0+X
	1jcfrkrpEg7E2NpV96amin/IwdoGOVDUIVEcpXWXpI9kjnohAdVhfbnb9C3tqPVh
	gKFMfttWl33cihZ6BFqhMBj1rjchye/WYqvhI6oFsK1NEqT6P1/qNqTOuadQEuit
	ZsVdZg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtq3ta-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:35:31 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd7f7065so4266556d6.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:35:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639731; x=1797244531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8nYFa+hbE8gzRGbeDWCRGn1UEGa3I1gzMGN3lp5uN7U=;
        b=LdQctjhjEpZOZd/ZeRBqOfbt2aNUhu5s5XQtLZDZQHvV3tYtl+z+ixUB2ci/7F10oQ
         RPF/z3AvO4XHDl7dW+UwAHQcddp7q09fVzSkbaxfXLwvfkvmMJR6/VNGvYHBzFut1XGQ
         bIncZUijaNKjYbTPtWHdW8jpGLLjrmMUs3RJZwkT5SHwFCEAfZD5YGJQCUc0jZanQ1jN
         Cpp6B8wR59XDRZ5Ayhhu/WoZX4e/qlYzJ5oVRhYyzX9d6oPVQrbIAacTQeaXeUFrS6Zf
         w4fuacHldZ7Fv2gp5wRvpAmFhajBtjtzaUR1oOU4Y3TVN00cWVEeiBUbcZJ2nn8TtIxs
         +aVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639731; x=1797244531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8nYFa+hbE8gzRGbeDWCRGn1UEGa3I1gzMGN3lp5uN7U=;
        b=jI7ghBRVBHmgLlcAaUaQtdRQMe1wJEyeXShvmwmCjSJjThueJhj2S9Xn0RC95wuxfW
         Z5XnIFhSMlH0DdE9ahucddA9wnKvHxxYqWYRl+6NB0sVBgl19g64ZQpx8Xy++o6hlx2a
         blyy00MHSL+Db/BZKZuvE92CeYfiCwrDdNE6ClvfJ7oFCpM7Rj2ibA1imVHZ0RwEML39
         r679ba+tVe/HLl8khIhpj0xE8K5DcApy0egsin8a93lDdUsMJilYvuqkULg/1CcWIuma
         JiNkRBRN/gg4gJz+8Gy/iJXsMB49n62wpHPbLoduKUa95K7tr0woExb4+pATjlOo2cZi
         YV3Q==
X-Gm-Message-State: AB4q+uEkjNxOIT70x3bB4oJ9sF6xIZ2packS0DnQxKQwB1lEp7MCxMr4
	5SRIWpfVtVY0IZPQu7tmJOxTjIkochfrNKVDjWhpiPYGVu2QqaBSHch0fFvpdxJ2yrqYjpofhAV
	dWWmtdbXFPOLou2kb1VuiF8V9q0SCxcYY0DfqgwPQw+0ir5YeIdxJrNf7g/R8OPlsPArW
X-Gm-Gg: AZFdTZchY7j87xFzwEZxrfag50Stm4QhkxGDAzAGrpsNU8PK8BkW31TBcLkJ+4Nsy+D
	WDPC1e/jMIl9zlLRKZAj8kduL4uwjmxOkYCJj9+kS+2G9y5rAIFGuzGutXZRdKH5R+fXD1WLEBO
	/4x99dpRyDzcUi1w0pzsFl4pioaOhS2rcjzfDOqHolUSIwedP8PVYh5SR8+aYDihQLoaoGFISBM
	JCS3ZrNmYvl3zKF51o+u4+FFtxVrGr3rTyVzH4UaxL5kZRtbxuOFJxyeeExxxz74hTpxP8/Lk3H
	HQeQb476+q+gBRVeYaQ+cRyFBFUqLc0hhRhi+67QUFiPz6owzlc3WLomE/lGWB0d7ZO4QARNmjn
	v6DnEWOqCn01K95kg/3s/GsSGJ4rWFWwxjxcF8GMX67jysQOQPJ410i3PWdu6++F0tkEe0w==
X-Received: by 2002:a05:6214:5a0b:b0:921:c39c:45a4 with SMTP id 6a1803df08f44-921efcbd43emr147589676d6.2.1796639730875;
        Mon, 07 Dec 2026 02:35:30 -0800 (PST)
X-Received: by 2002:a05:6214:5a0b:b0:921:c39c:45a4 with SMTP id 6a1803df08f44-921efcbd43emr147589186d6.2.1796639730324;
        Mon, 07 Dec 2026 02:35:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe56d8sm2854391a12.21.2026.12.07.02.35.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:35:28 -0800 (PST)
Message-ID: <031f873d-b263-48d0-9fe0-f31bce21f988@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:35:26 +0100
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
Subject: Re: [PATCH 4/4] arm64: dts: qcom: qcs8550-retroidpocket-rp6: Enable
 panel
To: webgeek1234@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261122-rp-qcs8550-display-v1-0-d513d9819a34@gmail.com>
 <20261122-rp-qcs8550-display-v1-4-d513d9819a34@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261122-rp-qcs8550-display-v1-4-d513d9819a34@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX8iw4/LoC6eUk
 1jsXmYd7NKs0ICYTBlzm2ewIWvQJum/riu93jZFe+l5a4/BE0GhnZf/PhWbHE/2ln1H3Ce80pBL
 1DhZjokcvjbl7hqINVd6efeQ4b6inR5/8mUqINT233vtSG6h5bdiGwM8FhWzLidxR/Y/89hgSHR
 cggZmIkQIH+ShS1wM4ZdCTjI4DZuzj5MOpcIMdEWDBEoAlG90ezYMGtRLK7XuiUqQma3nvjSs3M
 ppTvrSbL9T7ZycPWUvWMdxdgR3EHNGFajARIiLuNrXi5UEkik14fuss6m/DOI4trUj1uWgjuzS5
 hvQZdfTOAH9CPMxWQMXcaqftBToDvGudXL3+h5TlZAjP3khZAMRkYOg7f4rJXO5l6M3cdHrVzJ5
 s9D0eEtB0gQ4zgc/bNSM2pc9bjB/C2v9pPdBHK8+iXRATmj9R2B8RCjbOhZLc16Fus0ig9q7OKz
 2PO/uZvEFAfi+Xvtl2w==
X-Proofpoint-GUID: 7_8YtS407sFHbWeq8bbuTRdzzhD-KpgX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX8/n7thO8AVtF
 Aub0/H9NZ+RjlEg06VHemD/QJYVKZCLEmztt6DYJIFbGmAOaPMnBaUGNPdQspkHVzz9c6ugIbH0
 8m61vYSG74ttYUxf64/x0mXrUTHOeng=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b168bf3 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=nzrgtnP3axMpPohIfhoA:9 a=QEXdDO2ut3YA:10
 a=J4saplWpJU0A:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: 7_8YtS407sFHbWeq8bbuTRdzzhD-KpgX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031

On 11/22/26 10:46 PM, Aaron Kling via B4 Relay wrote:
> From: Aaron Kling <webgeek1234@gmail.com>
> 
> This is supported by the Visionox vtdr6130 driver.
> 
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
