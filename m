Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305317;
	b=JEgR8quyxIpvkQpUOyYuUMzgNNzeDSnvc4JYYRTkT1+5vYSbWEAOP4ZzDXTHB1C4HYwK
	 6gImUbYP28qEReNiPIb4zndIdzrea7Cp9t8CQ7iZSSHc3SerTcavm0ye67RS96lqpQV2f
	 L8CPU9DgcbzWcQB8myk4Ds28MwzLCAR8VtIVrCMIXL+GewpYKm+cBPYCSMQeulhHPi1/g
	 a0WaA7fbnSQOExnpNmQ+kvJN5F/BuIsz5C0kTW1UB6K0bKCRQcwdHiaFk+vvkdiDU5fCF
	 vDC4XeDZKWqrwn0wz2+NzR3fzromh+VtvR3ciu4evKLbAFONzxjoCHGPWUsgdLBxfxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XgBhbFtBMSW6VZ2LjlgTAtr01R9CNuPvEXTT0Hp7T2U=;
	b=QkHG51Aa2lWVfDeM//7uyEpupXNMhxGXhg29H2ytUyUzVAMgSQ1hUNZ1BZolWBT70duh
	 VAFVe1Sf3QLXSUQJbM0IU3NZcyIYy2r+rgbUn8Yr1GUSJZgif5B8ESpceeSffXk2ULzpj
	 B+22ipdadSO/H1wLcOjUzdjf+MQzx8enH+ReiJVMeyVNGaBuIMZsI7kukmLZD4rcvnvwz
	 X9R+5rIft49NNzdog/aR0ob10Pamezc5VMuk6C2lpjZ+BYAX7WghvzcKKws2aD+sBCauO
	 MtgZU7QrnPKhF+pGLCBnR9pjXGuIaR75zBvNqmU8/6aEitTRturqviOtTCL9tgnIPvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9vXAYJN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWrRSJVf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1926D606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1926D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9vXAYJN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWrRSJVf
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DG6Jo186186
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:41:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XgBhbFtBMSW6VZ2LjlgTAtr01R9CNuPvEXTT0Hp7T2U=; b=W9vXAYJNEZFobMNT
	C3n/zM7/1DXHrwie7snhExkULgHLdQY8RWil+a47ffw+/3uEfM8BunWKWrDFIn5k
	kl9VUw0TZ9CjabPJOLBgt6GfFIxJE8YDLOsPkJtu+fulv9o47UUkkyFfFWuiPE4h
	tA1Rtlky6EjdAMBfNtyXp8RWsbvqGMmdpnmPuGm/2zrO8WPH9GQkH40DcZVLyiCi
	EvbErjiU5PV9yItUfidaz3LjOFHK8WjHdjGJgYBZr4jzs2IdAqSkw/G/Vgt0A6Aq
	Zd+tHKDuIJmTIkS8Di35/kEyIhK2BKHNl6F/5eiNQD7naJYgovIHkX2k0no/rRun
	P+WMAQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hs6k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:41:55 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so894292e0c.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305314; x=1796910114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XgBhbFtBMSW6VZ2LjlgTAtr01R9CNuPvEXTT0Hp7T2U=;
        b=QWrRSJVf9KeWGaRtoZEXlxKZupfu7itdKxgTu0H4lPZJgI9h+0YNIYhEX8Z7P9fkPk
         ReCllPkMIY/xxw2EcISS2V6G4XIct23SE+OrW7Kc3mmgZ8LfxEUgENv+mOxhJ3dRnwnf
         i3UX6okXlNDEU0PIvp+VO3NCxgu8RvbkA82LxsEiWBmO6XDBpNFEj0eWo5ZR1MV5gAvA
         ubLR3k+u8tn+UXkTLKITsRFaq4bQN9FnqTKMyWBYVXNv04NYS3ztzoQ06DWawwNHGkE6
         oukZoU9kPohQFwAtgsEyc9Lrls/NZ/yWlpxQPlfPCHtt9Y+BkBUe/Wtdwcp7jcxG0XD3
         mfvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305314; x=1796910114;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XgBhbFtBMSW6VZ2LjlgTAtr01R9CNuPvEXTT0Hp7T2U=;
        b=ylP/Um5cfdOM1CXjjgwzNLLLtoyozCSFXecdcUiIM9HunBOGFgH92fdr2QMOaEaVGX
         jAYOqGxD+wH8LMXcSHoVklDs6A46uwXwCrqLFT3K6PDDtIyh4DpkdVYYfc8ERpI5YrBz
         XyYfNS9ZHXhMj5aSbrEMlYSLFPt+oC3b2M4e/omY6y5A9oW8AbsEjkFbbW4FsBzjUi4M
         qWr3uiTySoL4Y4AyYhfytlwaqlpBLEs28IdRJq8M/8A880dIrqt2ICq/cnrk0qganGpv
         VmfALRH1O2+yv8qrNDUsOo33GpUmdJcgkVuoHXoMIOTxvY0mQ7mIbrqHpkvoeUGUHUnD
         W8Og==
X-Gm-Message-State: APuU4Z9qMR6/agDcbsUxFiM2mPV7EKu8UXtcVBd1O3ePhre33v8TCkDE
	kz3V/FwK4LfmnSFYI75PuUO+lvIMPiq62oQNrJlHjLpoCWIlfgusON6vgbktXE6KNaaSu0dy8dJ
	QWj+JGB+0/bItmTBoddRfBbs9uofuGWUFLnporoWttk7LoDNFH28TqlwVClNoYAFVpJ0I4dgiJo
	9K
X-Gm-Gg: AZFdTZeh04AWLOboUbIHKefUoUOQWhwC3Cki/DsU5z7CV0pkTVROojL9jqqygXrI8DH
	IFylAR6M5NGJcvy1aUbLqSTra5hrh2+4lSC4INyB+Lu6wAwHUBejxbHrzaSTxwkanwbbtbiRLK0
	1fraefqnhSwnVKaNC45Buq6C4Uf9rlheSna7tm8M1PTvj9pq/scuLf8q6jn/FdzoXX3tZCmK5y/
	YoG5g4kLUR05xLqjyj1thLiWPqlUUS2W4Wg5NC3QoIaciicwTpLQRCpCrMV2u7K099Jjn3IDlhR
	fj/6RJMQXTfbD0OG0X6o8Or3SiOQQP7Py8Zq2OBoGxQLvSmElQPRQXg8e1krG8KKEfSLZfXpDqG
	plHJDehrmouHBkUI7hPTmXbNmiwRU+7fIpd3e7R8RJq5WoaFwgPyQmaMGQN9URp1/lKy9SQ==
X-Received: by 2002:a05:6122:1990:b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f00f40add9mr1301566e0c.1.1796305314330;
        Thu, 03 Dec 2026 05:41:54 -0800 (PST)
X-Received: by 2002:a05:6122:1990:b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f00f40add9mr1301534e0c.1.1796305313853;
        Thu, 03 Dec 2026 05:41:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae9f705sm1453673366b.42.2026.12.03.05.41.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:41:53 -0800 (PST)
Message-ID: <5188098b-a4e8-4e41-baf6-20d9543cc0e4@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:41:50 +0100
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
Subject: Re: [PATCH 1/2] remoteproc: qcom: change resource descriptor for
 sdm660 adsp
To: Nickolay Goppen <setotau@mainlining.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org>
 <20261114-qcom-sdm660-rproc-pmdomain-v1-1-980f956e5154@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261114-qcom-sdm660-rproc-pmdomain-v1-1-980f956e5154@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b1171a3 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=MnTBj0CqWD5dV9O5OS0A:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX9RqwWdtQvUZT
 BQkNiJPcTOnJ7t5v+Ao2LKFlyPD7ZEqDBxzurldPFAdI/u6a5bD6aiLegGJ3c5TMfoq+cAzkwfh
 kkxHq0cvXkjCvX5VZhTnB0rSAjL+P+E06bN6GgDYgPCyV6RsYBsTiBVNLZAOh8XtN0Iax/60pMX
 ISnDV2KW/qU+6mkEiyrhCaK2bdSycUpjJAqAnYKHCQXYe4/3PYQ05B4KIdXMGmi+NlyRrRhgshT
 4pCk7s0RhafbglLshYZlo7zbbo0NKG2BPw12pGO/zlCqAXlNIq2OaHblw7l6o/UVRYvApaUlrOC
 RaSodDwK1Se1S2zJeNajYdOMZP7gSBFmTCZY72LcSyGPlc19sk9xBfx7Fo0nbRmWsB640TYv7A2
 7ogBiQGzlwWazJYMb1im8Qq9icidTYEcVyWV0QPDmUYizKBe+OZq1b0fp0oXdZQHe1X01OHqACn
 LNmI0ybnUVZGTqoRXBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX5uiEm0EFe+AR
 6VKOXf5QlQ7OeoCe2DVSf+We8a5vhPginCZqeD+WJBQCfsEfdQOo0Fqg9rZxsl5xTFfbcnzJ14G
 L6zxSi/rtyzyPUE/MbAw19nAB7HvHGI=
X-Proofpoint-ORIG-GUID: WR-S6mzrf8WaYB4XJUqBW6YAB11KX5p5
X-Proofpoint-GUID: WR-S6mzrf8WaYB4XJUqBW6YAB11KX5p5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/14/26 8:23 PM, Nickolay Goppen wrote:
> Generic adsp resource descriptor lacks support fot the cx power domain
> although it is defined in the sdm630 dtsi, so change it to msm8996's
> descriptor to add support for cx power domain for sdm660 adsp on the
> driver side.
> 
> Fixes: a0a77028c85ad1f6f36c3ceea21b30dc43721665 ("remoteproc: q6v5_pas: Add sdm660 ADSP PIL compatible")
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
