Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662450;
	b=WZV8HX3IlKQBk7zOo/rmadEljqbjaAL3SbbevVnzHQneUadnTnM56OPD0GT6POTwFump
	 8pZ2SVuy12YprgWQcES7SXcGaBHcgKFcE1phqVJLqA8uxzT6/G+nrkSYLUBBifjR/WBNX
	 PwyoJg3i+/U+eUSpod08TWZq96M10SBfYue2bt6urNBN8m6zh+TMUB1L98Ebs8cPDeN3l
	 rYpwP6DyYM6fErZZPjsTu80HB6WXjXXKRxB70wDsqMDHwhf7bcPz7FRPc5cvJVbBFnG5a
	 tXSt4/QhycKRhHsIpCv58z1BECCd8kLpaAgBzLeURTcE2zVieMbPBek9rLMdTy3sgLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
	b=yE4cjZErFoV+OE+oEnjqGpzoNkC2kF88X7IaobEivtxKvJGt4U0D4XAtmwQLaOC+Xsp9
	 cS+X+yNGT+4rV59URYmUU6ADj9bo6PVaGGJUHI16dK0KwACwa2hP9nqrUIPwwNv0xIlrW
	 UiHQxMKK1L2LjpNH3TZHjK9LdyeQ1EKNTdadM8IdZyrFknVDrrxKuYRplB4rmeghSggrv
	 ppgKIBfj6qs/p+GnEiIHoV/5PrJiLOb1tqedfUsq6l0g8kH7XQDhfXWdplzXbwDAQeTij
	 jRB0JihTBxYa13yId2TUGbefNNyTpTwDDo0RgoE3TYXoSk0OxmCpgJMoUOdT4w7E6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATcxor9l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAy6RAYr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BBD606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 16:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28BBD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATcxor9l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAy6RAYr
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV5Ao4165649
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 16:54:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=; b=ATcxor9lwJGwZK9J
	2nxzcyv+dP7beJkZ4gF2Zz98Nu/g9vYL8Dh9AgkEW9yt7393XBGk/CrvZsbo4ZDZ
	UujqqL/AsF3Trr8w2x7qdNHVDHXrm8876Une3I5hZZoK+l7ezdp7c58kHTSVe7xk
	oRn/Wm59Rgz5uj1WrcmeYCyLo+GOWR6o4wTbIG0OMof8wt78DKswb4qFKQ2/4Lbn
	f34kD18nBzLRT7q5FNDyHyCtgRi1dAL7cY3R3RFtTzir6oYshDZq+MtSlitRjqS1
	S0IJSisY9/zSVumS4xnE/MNwS3CR5AXi8F+SDck6WS/K0BAPwcLjYKTJxdY1Bxl9
	YVipTw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e91cd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 16:54:09 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso8083751cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 08:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796662448; x=1797267248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
        b=gAy6RAYrSUyq1BPhCaqegSAgSttD8/KQlXUTzBcDnwS6wRww1jHpNOJBbt4zpwGvl6
         KIkHN30xPhUiQzXJtWRoIt4pbLaFwWIa+GjNyW+kdXpKwKspHyMWaj0Xwa3DXUcdjTqR
         IYOrHSwQuwF3bD8ZaZBfK9dMg9HvoB+ea5/SfnOX3GbD+RjyaYnMSTCP3Eu+q5/TIdQH
         c6P67VM7B6ny5aOGVSys3Bhqu6KZ74lmJNIEk07avE0gMQGasAk7JILc2jja4NYGadcP
         Qao5oubgLncTbDANnuWt88WkaTSAEsmqnK5SSsvWtpCVzuiUeAK0+tacboPXPBn/mpsy
         us6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662448; x=1797267248;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
        b=X5Qk0O20XrDgyflgwMIkyXXYiR8zT5kT+Q3yQHmNXJ3flssl0prWqtIv2XhX0G9FV1
         ChvRfwdsIghPWSZWT2NYHoAmSO9l81avF4amh76VLJxBH7ZTmnS10ob5E2kU2YBDbgEV
         FWVzRF3mMQkdPqxgssEvmWTgFQo5csg9wjYq9NDDpBd9/IsnJgTmNsJUqn9DAKPxteiX
         23RVPOfKz5mFNNo5tu7ijRTTRMKQp403vw8LowCUw7hCexxKwsumnlGiOAKwcNEd71Zy
         F3Ut+3iaZt5gYMVDbbMZiv8aSGyjP7BCabLBuJFelaLnrVpaBFN2SjU2j/WB+I0iJ+2q
         WshA==
X-Forwarded-Encrypted: i=1; AL+hErFjyiM2ybh6B9/0yikmWOUvI6F3RUfkmasJLPcH3DKJQs/+4uEowikMRxLYYRkik2ug1UkS8DXrdfBIOE7p@vger.kernel.org
X-Gm-Message-State: APuU4Z9qVV8fTPbcRNptdXtU/QAMeZeM8vQvoLr1LvGboH5QGTFiNvjR
	lIxqmHXV7gyGS9MopC/PvohEpn5hQ+PQX2ohwLlHOSU5gaNBD8BG9w6vUGCUaOW+9aAhzFOm12h
	kwmCf+/4PcJIbOdUesCnPa7YyVOLZc04VonmAKe6RJq3lza4NoNp+sq3wSiWTdrgzA2vv
X-Gm-Gg: AZFdTZegiauF0tDDJyzYmO98PqGm1V/igYwfoHiI1fWzN6D0poHLxK8XSyQ6TjvxzKp
	P845UAPu2wycl2h8KMDmnAWWpUX5h3N/6H9tl4snym1ZNctWo4pEPB821Y5ZaaOHXUrdcs0u6ZC
	cq5QwNRoCtSq8Bd/6x5N0CvTN7NbOsyeiOyzpt6LlHYNoi5VE/6KXwsDMMvfKL1feKeOfBcI7Xu
	bIM8Ao8YeSHmVxGilJpG2/j2VyWiFunNNzAJTNKX6CBWx3wvDXJsxdh5C7qzwgygd6Gtp6nD27d
	E1iYONAoweT5N8yD+ra8H3C0LSyq0Pnyq9dChvLs/yk+6b0TgUk0NyxWcc33ACOC4Q8ptL6lDyQ
	Ekv/uw1wdKWkldUVR2NBWa3esjNFZaui/WLF85WvbSUy/ENLtuIrlF1M6/RU5yYoYYdBX2A==
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr96206181cf.3.1796662448182;
        Mon, 07 Dec 2026 08:54:08 -0800 (PST)
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr96205721cf.3.1796662447680;
        Mon, 07 Dec 2026 08:54:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c526c34fe9asm387456466b.57.2026.12.07.08.54.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 08:54:06 -0800 (PST)
Message-ID: <f2da193f-4dbc-4c22-964e-7855349537a3@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 17:54:03 +0100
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
Subject: Re: [PATCH RFC DNM 09/15] thunderbolt: nhi: Resume the domain if the
 NHI suspend op fails
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andreas Noever <andreas.noever@gmail.com>,
        Mika Westerberg <westeri@kernel.org>,
        Yehezkel Bernat
 <YehezkelShB@gmail.com>,
        Mario Limonciello <mario.limonciello@amd.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, usb4-upstream@oss.qualcomm.com
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-9-a9b45c69cd38@oss.qualcomm.com>
 <20261201074451.GT953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201074451.GT953667@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 5RPtCDgqQKXzDdTF_tezSHo5AW28gFMR
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16e4b1 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=zsFhGrHt0Tu_1ruGWhUA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX2p2DPZGn6aMm
 XXZb3fQJBpWYjosmKmy8YNmsTD1+TeuXNrodGE2Ebce0lO7t/1zYHmnnpupa5HXHVc0S1AECJ5i
 V1EWdwKGd8xPNOrpn/YWZGvp7ncES1IzvFCN1r7ZwLU4QqYz8/pbVQaixX3CbDH3nmQAvx5IXVa
 ffV4d8fNly2jIdv8Y1RZ5Hjo1NiWS6XugPjw62zeRHfsnj3+BNcuBCEIkgfezuF2Q5jbLYWqA3H
 0ktPkAwKEndAhTmFhD4Ijr/RoHWKawNdvBzeRxpKITchOTHMyDtgo/gnBzNN6qsGPt2f/7M3MxB
 ixTWEhiimdpBK7ce8q/5dFvzXGi8PHSrIletEaF/lqAcX+r9ElQqp6RoEnppqaozDpGNxO30W25
 0xSa6HITupabJG8AeMMMrCkTCY3pD42N183XF+dQETp5ZLzYocLG84rtp10nZ3ZkISaNkB7xlV0
 Z6DduZ6Zh5rkg8JPYEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfXylaehyDS4Jzk
 wFYAWjjZwGJlSZAxUKM2CiL53rDeiCp+Ut3qHyD5EmPFVL54o3dcgBHvQjrW5AqSmkI2iE/6YdA
 IKszVVLZXcI23eClRpY+fU7wKS/CdA0=
X-Proofpoint-GUID: 5RPtCDgqQKXzDdTF_tezSHo5AW28gFMR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070057

On 12/1/26 8:44 AM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Nov 24, 2026 at 09:01:38PM +0100, Konrad Dybcio wrote:
>> nhi_suspend_noirq() and nhi_runtime_suspend() suspend the domain first
>> and then call the NHI specific suspend op. If that op fails, the error
>> is returned with the domain still suspended. The control channel is
>> stopped and the switches are marked as suspended, but the PM core
> 
> routers
> 
> Note once the domain sleep is started, there is no way going back until it
> enters sleep.
> 
>> treats the device as active: it does not call resume_noirq for a device
>> whose suspend_noirq failed, nor runtime_resume after a failed
>> runtime_suspend. Nothing ever resumes the domain. Hotplug and config
>> space accesses stop working, and the next runtime suspend attempt
>> suspends an already suspended domain.
>>
>> This happens on Qualcomm USB4 routers whenever the router firmware does
>> not acknowledge the sleep request in time. The op then returns -EBUSY
>> with the router still up.
> 
> Is there a reason why the firmware does not ack it in time?

Mostly PEBKAC. I think we can drop it.

Konrad
