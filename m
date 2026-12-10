Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901929;
	b=K7cX5OdiDnpVerYClRYflgKM9ur4Zb/vNYClgLRza1QnoZM8p0KT9J3ekdupQjPwodVj
	 wZd4cEh0NUe/qS7H2NmbJXmbff4zFMcgcIv7TUe3sSFfXMGiGPwKAQOiA6iBd1ggKW4lS
	 wlNMfooxN0fjTNbCgXOkKwbBVivACfs3qSIu6UFPDQdah3HqpntKVPVTg+p9OetjPfqG8
	 CjRwE4ceXXXJvdFxfnRdir8s5DzGzpxfL/gBAuE6+u5seC9k5khGNQB2K6cjj1pUPWvJD
	 jhvqiey3YobzboXXkhsgcOLChbkkXCfsQZjf2bMRC2YaFuX6MICpecdL2stjU5poRzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901929;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Yrr2mLPZsCNuX4zt+kdZHqK6QofvbXHL4+jochDvikE=;
	b=rfkj2+V3pS3cKQCOIoQiGgEJoj6OEftHZLnZCUNwB2B2TK+bsOlNnTTyaqokgYEEmTZ0
	 MxmOZLWgx5tYdAZUAMlN9wZME2nH/jLLHc1zhw+j6Bt8BKc9aJzBfUPEB9XL3qHGFpX/N
	 Sn12Kei0gkOxXndpUk9KFt0CDhdMjasQL33y9acoJKG23r0dPOzQ/F7g794rqElGba8tV
	 /2fzq8aIm0Uzr8KU9KPxP6All3iAQfIX9vFlJJxRCxwrMKBaDNcAnU5XFrYnGPAtZq1u4
	 iILnBi8zOKilq4KO4rTP3zFfYuD//YsT4rhDtetXDkbZZ8VsavjiWKch+iwsDnNTKFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkeqZ3OC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hoNy9vYv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8989B606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8989B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkeqZ3OC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hoNy9vYv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SDV83900655
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:25:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yrr2mLPZsCNuX4zt+kdZHqK6QofvbXHL4+jochDvikE=; b=TkeqZ3OCcXiADPES
	raVjjqC2OOAHYMpLCGR/LMC9y93/cQ9/0Uhcbkl4Y9fu8xWw2K7oaFUJMnM4YqyR
	JSnc2rntCOYbXRkwK0MNYp2YjHI5bVthbd3Ks0C1Dp1rLeeZDP0F4e+bzX5cTGEc
	1asebJ6zB1zwr6UgkjRRuHkyIYtbem8I1Q3CRcA2O5x+ryVaOSoK5jduVHPXKdyM
	MC2F/cMcYENzA5mqdXm0ENOE4ojKib0auQZARPDJ0aAG2TPLlqw+z/IXZUIXDJwQ
	6lt0iVE2N9az1iJgrdD/XGoxw0tvnqodgNbQ4hoz9oNnQ/YAXUbWoniyKaikUpNb
	wbCPTg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjgv7a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:25:27 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b574438300so2666617a91.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901926; x=1797506726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yrr2mLPZsCNuX4zt+kdZHqK6QofvbXHL4+jochDvikE=;
        b=hoNy9vYv53B1ZT4PoN1q4nDmsZOhBZM2hgTTHHEs1CISL7JyQoTpQ/QQTh6nJxc68U
         IXgdXleWDT7eTooNMyGWKNEaLnPsBFIqXuHVgk6Z6qfowIeabugxJMT6aH7wy/rdZKFh
         yxn95nCJxe4GwV+X9sH65lPdu+yjZmOKMKY3eZHQXCMzUiiBc7wMmXi8S2aGclNQyMhy
         2gvASwnlZ67tOG6/sBavkE3LLzMa4cx2CK0ikW0Djp2bUTYWxUcZB8srqj/gnVSi5/db
         2GYBNMrGhqH0LwcVNWxhbfOMSPFT+zdQpuHLYO6Tdw9rpi21otrtDysC7OfK+JvPeJ41
         L1nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901926; x=1797506726;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yrr2mLPZsCNuX4zt+kdZHqK6QofvbXHL4+jochDvikE=;
        b=PXeOlEjTcEugMHOY1wGvIrUEsjEE9RZ9NPfmhj+dIojEg5cXFnR2GOedw3e4ypskU0
         VxZep0GNDXwCkxdkDN0SNoXJpGcVac6EDPh4Jc6AgSNfDbNOG1CuTjB72PiV4/tt/Lnr
         +m+pq8ui1unSl0Hr1viCftaIJ4x94UunjOHpJ2oqvadDSQFvOSSHSF2yBxgNqXiaPEB1
         Xh+cBGezvhbj7Q3M+Poo7VEHVwbT0W+4LOchTT++uvvyFuWweQ1PS7/118KrLbdA4fNE
         d7V6e+INz04yvMOwrvtGilL9IpHNntdi8/PFmIxGn6iwneqkFj2lKO+5HHbn6qn10q0G
         NQpQ==
X-Gm-Message-State: AB4q+uHVASHcjIST5KQx62KDLOmq7BtU15u/fOAgUyA9icbwfEPbgw2S
	IusTHvaHio/PjK6mnHvhnvsBMlrcuoVPByTGq13izmgRrKhv46IPyKw14JJnNz4jy/XV4FzEjyN
	jT3UYYAGrzXhmyBG8VLOsL3iTbeNiXeyuLKhWujNqn3Zu+Zj9ZVCXmEiJa6R7MaxTSeLuT0GF0D
	R8w14=
X-Gm-Gg: AZFdTZeL6+4NoYOhHveOJlSwvyRFwRPfNi3DOXnjTTYndpcSMOxGyYs1ucOTG8rxYpF
	4NJcmGIVTakXlgSZfXixyGWitshV3k3c4amwv8kd8kibENLkUmjbwUFjqIMYqeXOApikjMG5Ci+
	9yzK/ld2MI6FC3e7CKwmvM9J8qATuiu4boertTNtyr4XTtiby00NqSSK7HaCW7QeUozchFa87jg
	2ewdK9IseNjdpvj1bB0Tao0ICQWumaHvBxH/AJ8bhKOJ9BqsMSQQL1Q5TaHLZzothYjREmiltCn
	6rVj88VfDJcANI8C8Plx9qD3/6TKXYqtaByESfezm7dWCkq7UvP1DXiXg7zBdXIuBi08UsE2Yp3
	/SEXvPbXGy2I2cnegNlMddBlJay0JgcAj5lk6704ZGW5nNp060wk7nw+Zycrsxf9HfspmpZpsZm
	9j86HnuCiqM0b+CLhFFNurq7LrfkxlWWbWcsxzcJAF176cIVzZ0a7aPrgT3iZ6NmH6Jg==
X-Received: by 2002:a17:90b:1d45:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b86f5106fdmr5644285a91.36.1796901926184;
        Thu, 10 Dec 2026 03:25:26 -0800 (PST)
X-Received: by 2002:a17:90b:1d45:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b86f5106fdmr5644264a91.36.1796901925711;
        Thu, 10 Dec 2026 03:25:25 -0800 (PST)
Received: from [10.79.116.36] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05433c3sm3026314a91.7.2026.12.10.03.25.24
        for <linux-arm-msm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:25:25 -0800 (PST)
Message-ID: <f6d3ea17-6ef1-4ddb-89dc-d4f153ff7de0@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:55:22 +0530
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
Subject: Re: [PATCH v2] arm64: dts: qcom: glymur-crd: Switch WiFi/BT to
 pcie-m2-e-connector
To: linux-arm-msm@vger.kernel.org
References: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: N7t4b_8md8yaE5VghrnOfpUaMWljX1J9
X-Proofpoint-ORIG-GUID: N7t4b_8md8yaE5VghrnOfpUaMWljX1J9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX1HBQU9vReL7d
 7KeL20M+d4SflvEx/xFISJaFoYdEcZRto/kV7z9s/PI8o3x+w6hcj1+uhiqU3ZfaCTjlfLz6HIE
 1uMyOCegtsEtZFUnarCwaueu5PCY0rA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX/vENX7sUECWv
 WFBMQ+0rPcISbZDcMCgp9JF36iMWKxaAcGUTzDdS1J/yHyKcRtyVFY2kpmuQjT1QcVLrEMgKTU1
 tMyeWkUYPxwFwLt/Qg1tqROuTcsIPpYO8/D1E5+1qFucLVzs356gH9uo37Y52qqSHCdZ8LGsBYE
 e7Ey4jExgehkhSjvcXqbMk38zrdHIfGshRJDYoI5VqNxwl1zG+6EtUJjhZw0tKwzfqHR2gCPTen
 JK4z7ecliXypY+qQ5Q5ixUG0qBE+D6N36wbN1UHElwNpzkKMtYbUigkoKPkJvX20c6XOQuuJktZ
 KwnhnJdbEZwJf+dHBcRbLh3qpivvkjFFxVtBzCRQiK4ShzS+lnNY/gJcKEr/AkTlfW2qwklwThW
 582jufhaLMm3PnhcQ3EIjHM4jDy1qQbyRn75hSmqsEPLa/q+paoZ5z/R8AKEUzBR9Qhi4VPD/YS
 3h/CMCuW1s8KaSVH+lQ==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a8c27 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=rMxW1l5hdUYzPf63uicA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

On 12/10/2026 10:44 AM, Zijun Hu wrote:
> Glymur CRD and all its derived variants attach WiFi/BT via an M.2 Key E
> slot. Switch from the fixed "qcom,wcn7850-pmu" to the dedicated
> "pcie-m2-e-connector" to support more types of WiFi/BT cards.
> 
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---
> Dependencies, all in linux-next, address Sashiko's concern about BT
> power-on:
> - commit 7fea07497112 ("Bluetooth: hci_qca: Add M.2 Bluetooth device
>   support using pwrseq")
> - commit a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and
>   WCN7851 UART BT variants by subdevice ID")
> ---
> Changes in v2:
> - Fold into glymur-crd.dtsi to drop the extra layer (Sashiko)
> - Improve commit title and message
> - Link to v1: https://patch.msgid.link/20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com
> ---
Tested on Glymur-CRD
Tested-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>

[...]
