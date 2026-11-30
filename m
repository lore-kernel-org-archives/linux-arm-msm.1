Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028017;
	b=G/SzCO6RchPuy4mw4OVREBW0O1jeiZZkC2Xhgdn9Qxe0oKo1YBdvAYkfRONQZBBSTEY5
	 NBTvlk6dd0J7AyWu97y/dhg2WtALuOTBrQQeDVOhDXDN1mOddH5TZ3nHK6vuKocOqjka2
	 3feP3LknjH5f8ydyW7oPIcuB166UoakV+Ck86ij45LOaU2IYFercyu3zA3ubDsoJUrTts
	 zGUbizl4g4wtXBken0z5+mz//1FM8qOH2SMuMKRGZVgnS+3+MKo/ctT4mv5sAHVwod2pW
	 9Hxmb2flTfIGrk9iJTWeAG7HoYgNrS0m6MZfjCOdbPmsXtmizfkYlOcv05Gqe7aCX3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028017;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
	b=WYqbAsxagtBRUY2cdATNTCBS2PwGNYwMk+3vWaVA2lLVDa+1rNXmKtoch/6DQo5ZZVPI
	 0ImWjyYS+14sS1BjKreFabKgUjQb/nD91N3jNQm6J6vVGRPpWPa3KUqIE9Pa5rGa9I2Ya
	 1gKVL/g7E2M0AQKattDtWPdwMs+nvlE+M4JUhZ9uiRDCzQV0GW4ru3wLOK1Hlp6qMAqQ9
	 ePFGWo1CoEUwqmxIN2wd5zZoR/V9arGZtUbHAwyRgUjVu7S96HApdcoeHQK8sgsehBcEP
	 fT8zurJisfEmx6gueE1HRDm0NQ7si67540vHkKJUltXtE7ItqYfRTuiDZMPlYVTHU9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bQOlEoy2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPCq5MpL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2707C606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2707C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bQOlEoy2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPCq5MpL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7aWsj1461696
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:40:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=; b=bQOlEoy2klWIOKsd
	bVVRjwvL9Xeew0KgEznX86oo3m6sjG0MejDlMvdmGV3q9/uBwF1rQXeaAfsjyiZu
	q1LWyN/Lk7ZbzsvoAT9ljOp5JjK8xtFF70CpZdU4+gXcffWD4ZvqK0t5OUfZ4xH6
	sjbaKDoE/NLpE0rpy+PM1olMpf+vDaT/LwEBOJxDfhmKvfM1TgEQNkLC8AwhE+fZ
	boMh50AzhFxCmitovUaoJhntPQl30WPQYrnB+jCWpixpxOGC+Fs34Edicu1GU7mz
	rPqOHkfIudy/VWRzBbKj3rhWxoF+HayXOAuUlgMBxQN4843LY2rgapj6A0qnYwyJ
	xx+mcA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfr7s6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:40:16 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d3ad11f50so14244981cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028015; x=1796632815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
        b=bPCq5MpLXlDKYeSi6/HtTO3qRKjXBnOGhrO644IpSdvk/a441DIkL75z4AmFdxqvFl
         o02OnC5lDllRtgEvuhlxQ97U3pLzJHzBoV1E/IYCCgSyjRSVypE4B+c1CqAv/x3i8R1q
         KTqCzfWtHY4RfhuD9vOy/SpmoJlzRZAqYZRngcSYwDihsv+J+FzwPIyC11Jh0l3Sl3Jp
         NtaX4t/+ud5IXCa+XT4wgKRkDzjQuzexxF62J/kFyKc53ESR0gfN959+owoRgvgvy6Lp
         hVTzfcVNSS0rkS3f+6q98KMMQEpJtGHKxEtN0pI6/Jg/t+wvWenZmooUlbDIRpp/uDRR
         LPiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028015; x=1796632815;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
        b=QpVlUWp2eixyx2+IuKpvex5h5XLfTiBgIHDwhw9vzX4TmO8ilhf6uOUyRpG/RSbQ5M
         mbyBPlC78QkroKvOIikltstiSDzYwvg9V0RUE+4uVy8yz/pJys+aEYt2m5aHKCZZFTBL
         GI6pq9TlBzE3a5XeP0pS/Pn22BgeXr0g3DcI7l5cAhtYQ6sCmjWC7LrXfYOBI+bTJnsL
         JTCsejmFTgdVoo5Nkje8IublDyfHc8++mVnrMZxE2ZOjM2x6qz617IA96f2k92h4lkm2
         WFfEQ4YP8C9tTMqTgy6+wcQqUE61n+BuG3HGFbBOIIZZPfkNzrQuMyLnYLLTTEqjA+h9
         WlOw==
X-Gm-Message-State: APuU4Z9sDDe4bOVWQO5Zb37a5Kc2TXSKpQ5wbRQGYFysewIotyoRhaMe
	3SuLQSgA6qUqvsOfVArBpkVZuDa+r64PnZCDD+OWV61J9j23ddNcRpbcpGPHddIVe2rYuflkICh
	+WkWi+qFV5KO9Jy9x5xQJ+rvWpwRdIy705yNGSWlxtfaZG4kdbNtTbkUmKjPGIR+vAvlw
X-Gm-Gg: AZFdTZcXhj15XAhLdJOjz2wBz8uP6szkMRtWAxbvEQ50b8iY+RExn9ByWb3wY01osgR
	JFR6G7aSSj5B5yUqCy5v7bzJUWb5G8wmd2lVIE1JcMirRopx9x2Og2eH0Mp3vpG7xIPJcfRug2N
	qcc3YHtjKlLKHdnlVEOWPWbNfWQrRnO35YZy7uPRhTOAjDqp0yPMZ/autzDqBfs1mWuqkCPEQf5
	HnR3UO5NIP7IWhIzkZ/U9yX3OUuP8XiUnUvMNJ/iYp6tij6nvA1orp0cew9cB1bM2lJ52LWXmTu
	hrWkwrKq8Pj/yNCcavE/hTOXxpQh/KUwRQlUf+LhCMOp91hFiL7HiNvwPeEbBHgnFbavlQ3k7lO
	B5a8xLzsgnylKL4iWZJMByElHTaGB9uZ+F2RlwylgQgKmdZyiiTVa/J+hx3iyn3sYJhwbdCw=
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580978771cf.0.1796028015287;
        Mon, 30 Nov 2026 00:40:15 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580978291cf.0.1796028014776;
        Mon, 30 Nov 2026 00:40:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b00117dsm1129622166b.80.2026.11.30.00.40.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:40:14 -0800 (PST)
Message-ID: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:40:08 +0100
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
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com>
 <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com>
 <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com>
 <20261127231445.3623202-1-lightofmysoul@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127231445.3623202-1-lightofmysoul@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX9Tecyogcj8Rv
 vO53AzmCnQmnjOAcuR1AwfhdDlKDQGiMhj9/gfjVz6MseeJ7HkZHp0puwESMyQVMBj58KW4EOQr
 FR9pL3y4DmPpsNNk45BbgymeQgbMwtk=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d3670 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=s1-vNi7zKW0dCdZMMZgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: B73MRRUixfNTwngB54NDKdhCk6lwjUgf
X-Proofpoint-GUID: B73MRRUixfNTwngB54NDKdhCk6lwjUgf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX+0G4BmUlJUm2
 iawlSzkAVuNXMrFZ0iu3GMn9cZgdraJEXhh1R4+oJcs3l18xm7c89aJxtyJraq7mmC3iVvvUG5r
 iteMa1C9VgLMDdbnXQVvRW1RXsTOeG4QSEbVJOCTVSWST76P3zCuoUi5hfJw0h9XsueGulkE351
 0T0QEJD5gC2JAWMHuqzalVnxmyVAacu02XRAGXnVOElTxk14oJDOhdhkFCVEeX7J3cy6KHqCxCL
 vOTwbONz7oFC3ZirXWFqPNb/sfigC/6yHJil7vZF7VsNzzWfFJmz6KDk2oMYwYTy7dQOTNlZatu
 ei/UC6/6+CymEvCqK56CFT9GJInmxx3XxLLgU/YhptyXJapu9LFiyqdnDckomi1TXI+zpV6tR0v
 VXLynj/Nv0awLPCuKp9+Op+SDV/KwBgxHX7goMG3V4VblWozGtEC9iJTZ4AtR2G7OZTqgehWqLv
 3Ptr2dVoZ60NCHjr/Cg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034

On 11/28/26 12:14 AM, Stanislav Aleksandrov wrote:
> On Fri, Nov 27, 2026 at 02:58:40PM +0100, Konrad Dybcio wrote:
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Thanks for the review.
> 
> I've implemented support for almost all of the hardware in my
> local branch and I have found that the headset exists in multiple
> revisions.
> 
> So, I'd like to make a split:
> 
> rename: halliday-samsung-xrvst2.dts -> halliday-samsung-xrvst2.dtsi
> add: halliday-samsung-xrvst2-rev22.dts
> add: halliday-samsung-xrvst2-rev25.dts
> 
> The .dts files will initially contain only compatibles.
> The real differences between the revisions are the DMIC drive
> strength, the display panels and their supply voltage, so the files
> will be 'empty' until I send my sound and display series.
> 
> Is it OK if I send the split in a v4, or is it better
> to do it in a follow-up?

Do we know if all of these revisions shipped in production?

Konrad
