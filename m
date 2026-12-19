Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646131;
	b=tjEJkFwhdDw3c/5t3/Jl1WDUuvXlSRkwBtaNw5F0InbTiHGt5/VScGi/lYXT7JIK/BgG
	 FEdDR7btoTZolzuz8gIYUHy5dzNRhTVlwCu6Wy95dd5lUh17AaOOpEzdW2xqtYg6n/2EJ
	 IBaTiH2+TDp5XmY7GL/rmLfA2cpkIP2BEkFZT8TZ7fUPZgnIUGsXZ9maMEIBfW+ZREuk5
	 ETy2oSWWeUEyqO6C1WoOhntBSphyZUV0PVXVkk4Pg06q/drYRTnMWpGnPI4XRzVP+3fDQ
	 rGirSCowUt3XYxsQk+WnjR+4CBHKR/LoAWT2R16fWZKkL7Mk1moVYoza6r/YY/7lUuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
	b=KUQ1wzDKzIJcmfV4IQtCoUr3XVTPbZtLHN6ITmQbwTPYetrAl/ZJOEsTvPOHSFvYzJHC
	 kHm6ieTLg9O/diXyePCsYEoOBosCQCVydybdz5lwI6LE2o2uLH+Jc933ur+FKcRzDR6Oa
	 vpHvLMYM5bkRUo/P8IPJfx9G6aQtgh9GxPvDrrVa3jXwcalaFsh6hemDSSjVgdyCb4OO4
	 O0gC8Ri7qnllQhIbhNBMVtXzEa9fOMyr1GsFWJn7YdCwXz1avMx/bhpWDsIFP6zUGDGrS
	 DxZwYfg226jolznmDcgXV5MMuu5iX6c+c2uzqX9Rxq8d+kj2BTBg7RElVQ84Idy0d6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QreJOpeb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N17KUNJ0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70DE606A32E
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70DE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QreJOpeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N17KUNJ0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINR34B2672421
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:08:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=; b=QreJOpebm3SwmHMC
	p1twLO0ofZdn7QiFg1ur63WaTq78wDczOg/fCUEC8UnfC0QqJA20GfMaxY1wecZ1
	3LIeIsezRKo6CdcO4b030eUp2KmsIZdr3qWVTMLsfjAEyQbAxxle0Xs/rXq/BgYX
	8lwbgAHTqMzHfao8ORevYhohiWi6DzeQwQrsU8ny6ieMowhnB8XAOwfVKrDihcYs
	a1Z/d9BI3oVleps9bv12dDwM0DX+CmwZq1pM22QjpGkISa1tWHcc/omhweViJ5TM
	iOHk7OCeXr43w59QWDfaFSezMazp5gBW7sOUNKFaQXkXUgZD360v6OWxVIrz2nyj
	4XjMgw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1va3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 02:08:49 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso3449165eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 18:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646129; x=1798250929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
        b=N17KUNJ0YccKGSwCpJTnnE54KeIBfVXm3LH8i+EFjgFD4ycRNG8kPt9P7cHU23mkEM
         0J584IOVrWYby5wRAg/x6LHT1UfQj4gOhlYvJ41YizkEPP7xX0lBczpZar76wfkkr9Oy
         IcSvvf59IU1E+EpQB41ymnFdI7ZmUv6dGeI09sCZHCPt99YA1NAakAGLcSWKs9myCauU
         mtomKDkT21SpICh9MXvcMRlo5L/nrifn0OJ8BM99aPRmC2G5faI7bNRlEe7CzrzIUsIj
         5Xrgmq8Rj48HUD3WVdOGHHA2kGyq0783hfmfFQvcoVUp4D0jWyAaYRj8A7KmRduQxbPp
         u0ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646129; x=1798250929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
        b=guQW6HiDhmncfJkDmUnCvnO9/huwckqaVxqN06iT0OzliuzXBKiAIJSot+nPMX0/bV
         8WMmOC7JiLlwpXLO+EjOm7AAxT+uRsryjMfKDz54bmEQV8ZY2EjimxnnTwMtEUO2t9DW
         5/hsU2v/EPkDlX/ufAKGNuXEP6DZQbkpZxP8Q01Lh0GheSE3B9hBZ546+LmDbiirgKde
         XqRTa8wahS9UGs1XsR4qLMq+y1fZ7734hoB9LUxfq0ZCH6nbAR20i7I8Dy3XBBFVvNwI
         cfRHFkAdBvK6LtauyelGeb0kT3+rfnJZR85w1xGh5qHinnYs4Ph0VQlfBzQv5p3Bh2/R
         6IJw==
X-Forwarded-Encrypted: i=1; AL+hErErtTr/RH6YT/GMFJ4dNkQi9Jv7Di33HEAiTKOuTIppjLkSY4q5aYqFxMW+M0oMk6orUYJ9pAnONzTmaUge@vger.kernel.org
X-Gm-Message-State: AB4q+uGAZyyUPkuS2MmXlZG+lOqire6y2lpnaypoNPRWcz2EOYX/ubtp
	VhbCOFkJjSUkAissuu1f3hg8BbsZl0ODRhJk6WralmAelXu4vxIAO7Ln5nRXwdzHvLxA9WW8324
	oIJHBLt7i5XcuGOrpR2tKggNpyogiegQTg2wzrZtMawwRpitzPETFPTRycb91Xu5bpRv8
X-Gm-Gg: AZFdTZcWys2o/JcOwhu6KlJW6T5t0c6FPfNr1R5EVE9/8OPBQ2vowwnXK/xiNe3LjCG
	ZQIzGNhTaJ1g8MGVD6mOLjrweRYIq6iJ32grnM+t/VbwRHG12m8G42v3YY6H2DNMOpbBmXiY5qn
	47bCv+1d94iyOpTghySchKeitLlZkU3mS+EDpp3JSyR+hEUNAZB8VXYs//VdcLGmGjyYcEusuFd
	5J6HXO+1bnov/uJajFEhXqeU4ItKWsY8S8TG3CzFXqch+j/rbMye5rsqc5BiUBtfaiCmCD0qLu4
	D6xlnWg+Z/98Y4dG99sySZSeR5Cq4bcGCiYrk0NLQyw14wUItJ7FAJ8uEdn/fQP3y+1kn+qWa7P
	mRTp1XaORj1P1Kn/R6sx8U9nHiEQh1RQnyCwkmQ83QfoltB3FhxECdZZ0LAtSDj4Oc+fs+HtBI9
	8MlrZ9II2sOHjOSmogGg==
X-Received: by 2002:a05:7301:5791:b0:38a:5ac0:89d3 with SMTP id 5a478bee46e88-38a9cf5b131mr200282eec.9.1797646128562;
        Fri, 18 Dec 2026 18:08:48 -0800 (PST)
X-Received: by 2002:a05:7301:5791:b0:38a:5ac0:89d3 with SMTP id 5a478bee46e88-38a9cf5b131mr200246eec.9.1797646128074;
        Fri, 18 Dec 2026 18:08:48 -0800 (PST)
Received: from [192.168.29.63] ([49.43.224.130])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm1156287eec.3.2026.12.18.18.08.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 18:08:47 -0800 (PST)
Message-ID: <f5673cc3-dd96-4bc4-a0ba-99a63e84fdb0@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:38:39 +0530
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
Subject: Re: [PATCH v6 6/7] wifi: ath12k: Add support for MHI bandwidth
 scaling
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        qiang.yu@oss.qualcomm.com
References: <20261119-bwscale-v6-0-9a9a715fcb46@oss.qualcomm.com>
 <20261119-bwscale-v6-6-9a9a715fcb46@oss.qualcomm.com>
 <b777e26d-98a1-4cef-96f6-cdab7918a1cc@oss.qualcomm.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <b777e26d-98a1-4cef-96f6-cdab7918a1cc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25e731 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=W8FUdM7S2ihg1w7pWsVfVA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=592zgw9_dL0iBQcN60QA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: 5PAZFnxYNG2grq1G-0P-zV-BzZ_RZgd2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX25Kn83T4jSGy
 AvcoFUTbN80b78iI94rU6XSS/7MbY1jYc+b+eIIWjhfiTqfu1aQ89O+WLD5pzk6moNpK6Pdnt/w
 0Yu6Wt+HTyxdlnjGMUKVKATXekZ9bUnbni+k0MNf7jm+KLOIAwQerthJohcZ8Su6XDpbqPaXffq
 CNsZ1yQYsxTxUQdromIRiWzjckLxd61MgtDnU5eWTsziNFIfy+E4u9LTrkZo2EEqiuAN84jyaWI
 8uvUPlHLPEhz2K5cz8DkX+3Ej8NXzGaCJZov+iqYFY9nPHxNM6XEaYOrHmPXT7COedeTcRxHtoX
 c0LKrkYsF0MiHiQbwJt9WPvdW4lc6xdtdHB6a34gk+QJ8ytadAuG6AfZRdyprMClgcITOgVHFjC
 oZpE263+KBc0cd+H/t7IDNpr7zGfo7x3VBF/uTL+e7ZikKyMN4dGOoR64GXGuq5c8Nd2DWtRpUz
 OXFJIzTlvVp6Aztp2tA==
X-Proofpoint-ORIG-GUID: 5PAZFnxYNG2grq1G-0P-zV-BzZ_RZgd2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX4CYQZ1vHc5h+
 OrPn/76OxG/waIkDBV3mjd6GBdYR5bwFmnUabd1LCc236EKSpW0uLWqFwnEfYhWdUcJrcE8x98G
 aO/qXmJt5wHxU2YBycpOu6RVya7E1ck=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008



On 11/23/2026 9:02 PM, Konrad Dybcio wrote:
> On 11/19/26 1:56 PM, Krishna Chaitanya Chundru wrote:
>> Add support for MHI bandwidth scaling, which reduces power consumption
>> if WLAN operates with lower bandwidth. This is only enabled for WCN7850.
> Curiosity, not necessarily a blocker - do other ath12k chips also support
> it?
It supports, we didn't enable it because we didn't test them.

- Krishna Chaitanya.
> Konrad

