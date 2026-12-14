Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246394;
	b=gu6bk1egseN58xh9lj32sZlikHqaXZ5ik3z5JvsYygXDtCPcNnkS8dPeLa2Sww71QSLE
	 BaS77vre6dGhUyHMyMixXBWZnkVRt6NMVzHDAD8B5eF3FGSPufKPJUvv4FWJZFWVD3tXv
	 LCAEyd9tq1YownHX6q3Zy8BjmyCUa5s7ngqwcmk7fVLupVUfjL1vvGfjXB+Zs+7Vi3G2u
	 G7EuedPoFd4lKs+//G/ldC+RZW8pzu9FwcAMeSSHytobxVKWSkQ9kyMk5NQz5Nb+ApVTH
	 EeQ18z8I0fBQL1RWzZDefOIzQHKbTbPkyRM10kBZ13KZe5adXIct+0zPzBsO/dswjcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246394;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RnbQ5TTypwi28bhPaj59sZkxf+6NRJ0Bdp2gIS7qk9s=;
	b=OKT2S4AryYEAD6Jtav0wspa8WMOJGvWjbUWOYnx8iyiSje1ESF6iZ7czJCZGpKk72fCx
	 FDHye+NnpadvFMIE6exdMbR9Sagfl5rqiO5N37hV34rP2sVqjgHz/MFX68pDuS47DxhxB
	 XpZ8yyivvccA7IekoXhFYO2Yz8BAj71szHs4WDKoXXb6wtGwmCNWb2PHCYiR7u5a1TIIh
	 B1l06yGBOqh7bRqxTfK0i000MRn49gE/G6qFBwmPkZeL6GO86m+MBrNITRb3Nj5HqODws
	 lQ93YY9jCUYFP/sWnJGyXGPycLZLWqh3QpQBsQyWn/2DUsqnQCAwGMvBb903V0HYroQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YTPi/01C";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+a8Vona;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D894606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D894606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YTPi/01C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+a8Vona
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEB3YE11047262
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:06:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RnbQ5TTypwi28bhPaj59sZkxf+6NRJ0Bdp2gIS7qk9s=; b=YTPi/01Cat36S3/S
	MFkx5S6WFDPu2zSbE32sEsYU7CEHjQp7NrQaWd6mHYZooeDC7BTQk9+4MVO1NdBT
	DAM0GqIAuGM5fPgniVrvmjsHSYgjqV27mImFvS1tU0WfdiiMCxYENIE7dIE4bHdT
	U/tl/IPO+KeItR/AtNYJ3FQmif5dSXSRulMlOhszO71kHXDSN7yRKX1dcEvUHNFI
	nn04ufYXs8dSwZnMe0GGpQbynN1/hDp87xPPe4YBYadifmi1hlzAIJwEz4NW5klV
	6JeKumJBGCtM9CNPMTr/8PazqY3tfvghAgrSTTTyuhRI5NxlL+vXk6ROPNBeC3rw
	k4ftvA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr09u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:06:32 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c97957d83bso68683e0c.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246392; x=1797851192; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RnbQ5TTypwi28bhPaj59sZkxf+6NRJ0Bdp2gIS7qk9s=;
        b=b+a8Vona/qJS3h+YFYa1ExMq12NxrKP4hEMCSxMVlBfFTG6M9O87n1HK9/QrRKoS0f
         +gk4piXy4iP4CXSyFNw4gx7xfun57bZTJJao+dGSoLD0/RgbegnchHU7ZdPopiGPTtDz
         K50091PH6Bh0BzzC54x2N+daFn4fKTuhcFHMJAQ9lLJugeDQ11yMiGtOsDQzXt5VNeWj
         eJkj0gn82FNUYkN3i3FoXNLJfZsGORYwsA9EAOmVI+fSWKBLIphjVj9PleGL28anKcx7
         yMxKW08tuLmPcn6zZK7tE4bhdATih6fgioEzOZygCdRiSUew99ajlgyFMsnb6Ns6JRsO
         zU/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246392; x=1797851192;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RnbQ5TTypwi28bhPaj59sZkxf+6NRJ0Bdp2gIS7qk9s=;
        b=Qstcip63cArSglmifyn35liZTUPht+dB5UX/LnScIAiGGoIZqjaPPIRJim+rD7fLEz
         sHeVkQZu++IHHPNbHp6szzWxEOdOHThRNBli4Qvqi6BVAgsGckEpDTcTcNv6oFeNRA0f
         jARoSMGsp6e/tiuWV8EodrYFUjrjS7caxZvCOxu037IAhvDnQ2It/HgDT147+o72ghpM
         NPNnmg6v/37hS/y9B+lQ2IeSzjJ299kUheMKqslwUcdaTSH3yoGn3QcSlHCIysVPkKlm
         QLoX3+mhfve1C4uCawDzkkUM81Au2cJe24e+Ns4BPMvO5QrgXvvE75uCAw8Gb0xCpCdU
         Ywmg==
X-Forwarded-Encrypted: i=1; AL+hErGTP/UmOLhDmRmUIHZP8lZQQUN6k5Y4G8h3uWc7xIOrDEyq7tQKZXSF2cmcret9WSycfNgejhMzBt4aD9pR@vger.kernel.org
X-Gm-Message-State: AB4q+uHrjLaEstioZhL30VLAl+vOEDQwbeaEdqtNkvqe24l6fMdzoNNf
	iL5VH04iVS7FH/ekCyqMtS7npopdJUJ2srvXtFKLSRX/5waO+W2YAZHQxMlPj81QBuSjCukQe0b
	do10gqvEbHLOdE4Lk5Ub147YKQyFY1FD/aLXAB25+Q3D4JZdjxb9GPiYQoKCSTeEePtuhfWl35h
	AN
X-Gm-Gg: AZFdTZegvvrvyuF8jNunyU+Ygk9t7KyYl1aH4d6ruP0a5kz22g0g9Spv1QYmZpIdSma
	gDJ6wfiy41FPRWG+6MwHDIBZnwuv7Q76XCsBbhEkZ3BLyGlaiL6iA2FomN28lXlrLSPsM/ZTxf4
	ElbXofOg3K0cwSt38CfjVjutoWkRfrlkMNW30I4+DUbUGjvJZjR3VDdZWJob87AvuMXc3rQHjws
	14GHC6kC+1PinyMsv7Km0V0gJPAtWf4rO7khisFT1EhOwnzy+BAVF0emMjUOotxKPgD/LpCihvM
	LXrCN60DGNsITLmIyzb//ZhYSzfkILtw4f/vUWqvV/qtZM85L5n0zshdZti04IyrDRYhlJqDe2w
	dDIwVVNwjFmrTDqTn1qbZOrD6ow1M1r2TBoSkSyjmzFAbgaEUPhqQkdcEHaw8EeVt+QtPuDQ=
X-Received: by 2002:a05:6122:815:b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f17ca3538emr3261809e0c.4.1797246391897;
        Mon, 14 Dec 2026 03:06:31 -0800 (PST)
X-Received: by 2002:a05:6122:815:b0:5f0:47a5:5b02 with SMTP id 71dfb90a1353d-5f17ca3538emr3261785e0c.4.1797246391422;
        Mon, 14 Dec 2026 03:06:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56018074cesm163978766b.79.2026.12.14.03.06.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:06:30 -0800 (PST)
Message-ID: <b7fd43a7-f60b-4391-9cb4-f8e43c8942d5@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:06:28 +0100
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
Subject: Re: [PATCH v2 2/2] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXxmVO3gPkUXEh
 vHYrpUOobpVEXqsRNHg+B7zNMwjwZilHyeQTn4HZT1yokwIdolxNY3bBCc/Pst3RuKNxcM2uljg
 Q8DAswyIRwVw3FmAiThQvB9cG57zI7p17lilWpEL3vcWeYXYVGkdkD9aFE2AZmwgBZzkvZH8ZYq
 r00io9QhwSZk3qpPWg565rm2kBA2cOMb1xNvLe1si7T3j0yIoLNeZDDB7F87TtSvIvnOQ4+tubZ
 Vxe+6lHPFCVYVSk83f2V1z+2grvkRfMICnmfxlg/qF6Le1O5/FZswIbcslZevG8z2246eRoCL64
 XVH/LhEHEGklQv7+vZ3Y6FUjMHe3kzxw42BJwUCeQui0W/iqese0+fWe9yh+zKJU9EBos9sRbM9
 yEBIp+rkrI23RRJ+J8GBfVn5OufFoSZs++82UWAcH2wDiWAldjJIftTVhxSKHAMZQP29oSegKJC
 3YMe3P3BYYMNT2hTHig==
X-Proofpoint-GUID: XJszHHGGAYuSl2AzXjWbY4J883QBGO8z
X-Proofpoint-ORIG-GUID: XJszHHGGAYuSl2AzXjWbY4J883QBGO8z
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fcdb8 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=Tq-tU-NNrmZTVJd1:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DNz-IBaXRLkq0BLZuBkA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX/uzpQzq9Yden
 gE4DzujfTEhnzeW30dGxEfcFeU23UbGjm1Ue5kSVFmUe7k0dHiYqSGqCGTk0Bc7R6nt7Xqqcycf
 heAAY+H9PkA6USrWxZaQ8pcneixOSh4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043

On 12/11/26 3:16 PM, Loic Poulain wrote:
> From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
> runtime PM: the device is marked active while they are on, and the devres
> cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
> the device synchronously and so disables the clocks. The error_i2c path
> therefore has nothing left to undo and must not fall through the clk
> disabling.
> 
> With CONFIG_PM=n there is no such cleanup, as
> devm_pm_runtime_set_active_enabled() is a no-op stub and the clocks stay
> on for the lifetime of the device, so the error path still has to disable
> them itself.
> 
> Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---

I feel slightly uncomfortable thinking about anyone running
CONFIG_PM=n..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
