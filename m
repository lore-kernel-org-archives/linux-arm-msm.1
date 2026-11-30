Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043505;
	b=O48B4U45G0pjIfPjeg7x4KsXLYmH6YcvAQ+ujvas1tm3JzqyrMBNmMvYuIEU4+McoBxx
	 gkJXB+4rZ651jn+tvJFGAzu990RgXsK+2aAdjI9utQUt6tn4UQdjQ3UtJIzzoClghzzGA
	 lszoWL/bsOgdAvJKrUAQYBAtU361kUOz5847yEBsDpV8MvxvoVEa1xTLCDfwSoRcpm0BU
	 pFquNH736daeH+4ykXlkv41NfEHUzbt5cvGKm/USgFd3gJCpHrIYRUhGDwWpn/KLWNILf
	 Vz6uuN2OExDuKwrh3ZHS35yT8H4q9Ne0Ke+kfhVVSYk/OTykrXLwWkI22qBqWtY5bAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MmANSog+frSTwvhKxGTLEH0hO5iZwFn5wnXJp6jF3jw=;
	b=3+pXrWWY1T98ovYLu7DPJ2VHeA0gB47lxWv9VFIcLKFbwGcKIidYp12jA4py7B+wFA7i
	 1KDSM+6j3Y6JcOogDuwohwzOncmGM6B3hqUP3MLWWJe2knH+m1lyhXzmlaOV2NM3DDNvO
	 wxhKSc80MezlVMz9BRHCMNrBBWBXZVyHxVXG52Yfb4Jq20pVhmxS0e/DFg/WIcJ5rqcWR
	 70Rvq/cbbXkeGYYgySQ0Lx1wwIWW6P+WCw+9dH4FnN/6NtLHq4xphF8BeW+V/1jSMVSaa
	 jvV6dAZXb0GyQW3e+OmxMNVInPPlNuKu0vLycRW5A3lq57u7ro8uykOjGDhKB/D3sKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQJh2H+L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ii6z4ywZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B914606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B914606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQJh2H+L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ii6z4ywZ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V0j02004036
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:58:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MmANSog+frSTwvhKxGTLEH0hO5iZwFn5wnXJp6jF3jw=; b=nQJh2H+L6ukx8+dY
	bHG4CEcxhpLS8+7qOjjR7Sdb42qU1elz1HyQdRA8AVrpbTOQuIlCt1SRuosaOa7W
	ULWIY0EiLPaD6tB8Y1Q2lowr+gE9efwwA9eGJKByvwrsrGBftQoji61vqlO7Dys2
	Hq6zDFawbalXVTtl6iEBtNcFDDOuWb7vuCTDYE3iBSsiDqRclZnammt0+mbslv6T
	5t6tqkXmmZzGvEuLXdwGZ3m1uG9b6ZwCmqSz6FIa1q7KZajT4AzS6a2qiS+Bo7z3
	zPmbOCrqT3m4bhk4t3rHhPyuoXdbADfZzNWbZ1vL4YsLvGAhaOKr0kLEjDBRsB1p
	xeFLSg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477hdnv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:58:23 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e15c042c5so157154241.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043502; x=1796648302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MmANSog+frSTwvhKxGTLEH0hO5iZwFn5wnXJp6jF3jw=;
        b=ii6z4ywZlCaT3IcM9z7EVjtf1POCApTs8Lvbix2F133R8JqMJ70zyu0/WYz1gxjAFN
         pcpqpPc4QCPIyVrFgOQFT5V6n9y1pX2tPi4JBi0NOhzillQdHinHgIYq+PjztgGn9BYN
         SlWw0SP19fVItse91AY4Dv5Qr2oVIjJEC3To0LVawz0ptbtL4KfPjMCV6FSPqcim9U2s
         K/hm4hWyt+0ptJ/Tdveu15kUZfsOy/gs69LHKPQao6PLVooXu3kZvC/6uywCHBAGEz8w
         af9sGmWdK2gAt1EE2QWdHZ1/VHuB3dVPzFsCnUKXwYTWxzVKoS+kH0imOxoISFLEeyl8
         SsbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043502; x=1796648302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MmANSog+frSTwvhKxGTLEH0hO5iZwFn5wnXJp6jF3jw=;
        b=HOJwORmiKFZbUST0t2v8ENdQaowzYh/N84pBFsNg1LUANPD8HYKaInYK6nZtvKsP/B
         k9307o1nbMRrjXliekOku7Iw7h1itkbYRWSGk/55cJkUHxRUnbZCTR86ulod/7fLCgyT
         hzPQi5aW3XhkNgUyxntn4vGbHLy8eogjxL/otLt1zqrycjg5wdk7Wg6NpQFJed/B5XQh
         RdyIfhHvTzgnRi29BjZDcfYBVssXgUUSCi09IL+KmF7n9eQon0vBAM2jntGg2zkKgUKT
         dhcDgZ2ytzfOXBWT1MLXw6vSlRLeehbhYaMVhQdGCcSgkPZsWGKy8PevXU7BYJno/CsK
         63uw==
X-Gm-Message-State: APuU4Z9YsdbRO+wsy/Ch2i8FavrYUm7oSpM66xVgtu0+SsnWoj1L2po4
	SatZs6w9z2BTOmggoPZBPRqgu41AMdr+x9I/71yfUvbMUrvAqn1gM6pXUplCh+AheamrOS6eLfA
	NO6Wn0OynvV689iSUfVb5DXFlAM0HhYilO1XmmASGqvS6KLa1uPGeL/8kzZ76ZtX+f9Dr
X-Gm-Gg: AZFdTZfzg6yi2WtZXadB7Q0vWZuBdHYQIS+EMiuGY6kE5K1d2Q8hSMPWiN4MqCZal2a
	vPeXlG2P7ZHQFodXUtCjahsh20rtqj/V2M4bZQNg/BPuiSluABHhOOCbPQe4UBFsGUpjAlWm8+d
	9F9r5303nO20JBaPdy1Qm1Q46zw3ZmosW8/IRaeN4/eBoe0cWmrRk6Ja0cqEtl6wv2iqygg5ywN
	UQZS93Jffd6SVlReIIutWjeaqME9pV8TACgD+tR6lnYSW6qUoKgfeCRCgCsNxQEjBQb3fH7bOp/
	H5XLwQq2YqMIoxvUOvq5jNT9Oc4klVqObX5r+hbpS2WaFHCYTbruW8q3+JPRjzbaXK5v+ZSk/iB
	4Lr6sb47g2SNo4DWQdHU20QJZlhI9PAe4xFj+5a/u7L4xCt5R//1EE96w4CbMf0p6IDiEM7I=
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr22145402e0c.4.1796043501799;
        Mon, 30 Nov 2026 04:58:21 -0800 (PST)
X-Received: by 2002:ac5:cc70:0:b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5ee8af22cf6mr22145368e0c.4.1796043501371;
        Mon, 30 Nov 2026 04:58:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e362bdsm14593664a12.5.2026.11.30.04.58.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:58:20 -0800 (PST)
Message-ID: <65991740-9d14-499a-be72-c404dda40873@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:58:18 +0100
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
Subject: Re: [PATCH 2/2] soc: qcom: aoss: bound the cooling devices to the
 binding
To: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
References: <20261128-b4-aoss_cooling_upstream-v1-0-55c1b0578582@oss.qualcomm.com>
 <20261128-b4-aoss_cooling_upstream-v1-2-55c1b0578582@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128-b4-aoss_cooling_upstream-v1-2-55c1b0578582@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: jDeUREXW19JEH9sdHjLXe8NBBAJDHkcF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX6yXX8Wy0fjGd
 QeD173t+xy2u+2dO2Lnv61MiR1V/Cz2MOB0hkllUh/TGZIEMX254HqIxKVRqO/dRaFip+Xv/aPS
 OtMDMJe+Xuht/FHEbG6NW39sa1umuoY=
X-Proofpoint-GUID: jDeUREXW19JEH9sdHjLXe8NBBAJDHkcF
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d72ef cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=5ReC3hO15RPMRFd--YkA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfXxGzj4K89M76D
 SkpcgkQWQL01Qe0XDdqN6ADA6OjHmmqgza5LfoaeErdkb3NcsI1q2EEq+kM5UMuthpY+jHBuxVC
 nwR89Caes8I4iCJMXtpw9rvoWhvNGab+GT9mrIMnnhquuJZ1GGVXReoe21oemHfg7iYESrbeB4P
 6xwvqjqxYaXcPXP0Ux8zLUWM/4gVK481LU/NfX0BsGcnJQsxrvZ+fP0Kw6ofijX1gX+xajNER2s
 J6qB7TLaBOXPWwQ3vjk++cECjqxHZ7ulSZTrVpqVYktcfUjkreZ1dhBToykt7SlQh8rBq2adyS1
 A8/NDGoDradsPOgbts+kTqMkUHp9RCuJxyvmTlLIOJZkT+1MbhrOwGG25P3DdqgB6DZP+/4zp2D
 BrS3SpxaBL7CrCgd3139p8G7GCKBxAcbn87kFS2QIKl9ayQx/2KZUonvZj5OhYnJfscpn34mv2u
 S9smtKH2prQ3Fc24Vmg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300051

On 11/28/26 5:10 PM, Anup Vishwakarma wrote:
> The qcom,aoss-qmp binding describes three cooling devices, cx, mx and
> ebi, but the driver allocates space for two. The registration loop
> stores one entry for each child that has #cooling-cells, so a device
> tree with all three children writes past the end of qmp->cooling_devs.
> 
> Size the array for three entries, and stop the loop with a warning if a
> device tree has more children than the binding allows. No in-tree device
> tree has all three children today, so this is latent, but the binding
> permits it.
> 
> Fixes: 05589b30b21a ("soc: qcom: Extend AOSS QMP driver to support resources that are used to wake up the SoC.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
