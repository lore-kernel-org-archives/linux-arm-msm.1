Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593986;
	b=icftOTd2Wzc4Ru5O8jdkv8eb4ndjONscFCiEyImA0oqHEVC58UjI7WQyEPIk3RYqsKbc
	 ePO/RcnjdsE6SaVhV+XNMW82ZmBkKii8wGI0PtAnvf8su2PIE/oh6Ke/94VxtwHAOhVZK
	 B1YuWT8gmHwYr0u1XJoMncPsjauHLf29XgvHofxdgPhJFtQ7OPJ+JOPyCBITNhR2SufUO
	 j3vO8ZhddL2dpo+gh9556VpJz1PO5M7W0yYp1kk920t8acVVvHgJspmJK5O6jAo7xSWfV
	 BVlo/wIiY5wVhnOsnIZqAUaRf5rg4VXmCzf5961U6/03D8hedn1wl8wjLjN51AP0FOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OnzdszScHhTEnlz73TIDrniDI0XWcFzFF6dvdjH+Dgk=;
	b=N3T9Vn163r2RGiAkTyykanqZNxO8/SHiYTa9S6+t212GqqWT6fKEV4RhjB+Zbvfdy1tf
	 DI2wqe/dxTWTXLOYQFars52gUWL/+rQw+F0PbgcQo/7lS6jN7bkiLMrUoJOlt+k8eB4YS
	 AVpGlo2G/nisdv1Hb++/QRW63QTjjZAclhvIYRtRiGgolwoPrkwVKg/tRnsMfEzfDekwI
	 xmE79+5iZR+iDRV9ccmZPI7QJL72z8t/w5Pu5lwIIFpBparG9Urs7Yi5CDI3kwp3APkAQ
	 +QNhe8YJHk32h3RIC2wS2zF9g3+oxU7d7jJPp/wCNen9HBjIo7VB2GMJC26U2gMBGkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LZF/lO7b";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LBMphGWR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DFE606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DFE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZF/lO7b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LBMphGWR
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QIVA2017003
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:39:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OnzdszScHhTEnlz73TIDrniDI0XWcFzFF6dvdjH+Dgk=; b=LZF/lO7bcsWnzOMB
	6SIiHTKQoYQGU78344FYMBnJ+yM318xPguunAtIXx3/nln80WytELAVPFYHSv8yB
	llz8U2nmeFcxeP61ryGUzxrciuFs1PpErrm5+bMdJugujnjUPAEe6mHDTcxv6j2T
	pYix2U1cxh0zPibW0A1g/cVlwDrQrHPp/GL5Skq9C3lXD/zy3j82MlNSDqvjZ1ew
	JbGPPn42O7itBwj20rVES6ONsm6KhxQBk23XxhwIUTsBIebkU1w2RpSWRBXwPuvP
	Gd+J26bhPomxBqNP+2egbuQoMw6txx8enmf9pj/HmpImHboPcbCI0X0EIPFGY1Ss
	HPF/ig==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abfbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:39:44 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921df409d6cso3075126d6.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593984; x=1798198784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OnzdszScHhTEnlz73TIDrniDI0XWcFzFF6dvdjH+Dgk=;
        b=LBMphGWR9Lab+nVfT+R2opXBoDeSdZE5/nXN/2yxuFjK1O7DFsnK8B2uoFonAfRNsK
         DWSFpHDjbImAtZ95CJp+duwuYjhsgB4LNfXs+amYEiGhow8Oev8nue5WQoLujfiO3/dY
         EKwG2NCdSaZtRj3uVUQc+k+QmKuiR8Z22mSGy02OXd+ByqV3siThn8uY5GgUvyn388Tp
         v0hiDYdsVxtd2k1wwRVJ7aOP4AtMYZHcf+RmkRYUq8QXUleJdpwH5Q8IT7MFmsUju+4+
         p4SVyN3Zy+d8JleHEJTLZhu7Oxj375baS4kPpnTV9sRHkSj1HXGPyLs/+n60Y7tfDwVt
         Y61Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593984; x=1798198784;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OnzdszScHhTEnlz73TIDrniDI0XWcFzFF6dvdjH+Dgk=;
        b=a/5L/fyroAlloHl1ez8+h6tnQNqUnrvN6Hw6QAbQ/jMB/+0QDvE4MkYlZLuFH9PB73
         Ez8qbbbqHwSg6gkOqQuCCfE3AbTlJFR9dbV80mHWrfHjUXCBGhZITiRAhITqh8+kiFp+
         5928gk5MfLtUIa0/DEP7SC+l1OX5hkwt25GCzoW84v6wkdrLLpCZB3ssN25at3+p3lfk
         awjPZkz8MO9B4x/0nIdEgrt3ergSNGCWP9tLCIU1aauQTJXLFkuLCxfNil4y8qJjk40X
         Mh+h6tnnjQkGB1oFvAg+98oy+6vArAGaaYVIX1/J2VCrPI4BdcS9Cv3s3ghoLoQLh4Vq
         R3wQ==
X-Gm-Message-State: AB4q+uHbWBVwneDjcBnA3Ur0rHepNCWWqlQfnnb6PddEDRp351pGYQa0
	WtOR+DsZbC15Xhp7dpTwhEtQQq5hBCF3NzuKRlEu5S17/WPIMtx0zf9mkDSmLEpLHxcVOG444Go
	JsgKv+temoAVynzIv/XaDM1xyPdUqQ775iyxiHYppMxS0e83GTUK/zNTTZ237i6xRNuwG
X-Gm-Gg: AZFdTZdVCm6Eg1QF6s1+ujXKbjv+L5UgJY/DjCKmJBbF29PobRMoM7rUT2OvUJmPc07
	QtrL0vnSyGcXNAQnOXPtX+386Eqzf5YFITdDKMbP910qrsGos3pZFn+qvcc8xev6eFtWLrLSuN5
	4Bb08oZ3ezapWDL6ILDq6cI8xE4oQemjtBL7oEhJg/L44pP7wa/oEha18BhWwAttyVzZVl2Rk1K
	nwvngwzJSX4hq5nifAl15of2aSRnUqIG8SQWqzC6a4y+R+S4rz0Zj7K4ZzULIR9WDAfSPwdubhl
	UtBrMvrTRuQz4ayPtMPJMKEuOraVyAFjSZiloCVTd0qShRg5jK7l+ZiEQAZPZNN/RvLGYVRdQd0
	hE5HDQhEefgVL9zVcuwx6xhj/hWyvU5WvqaIrMiymb9tER0Lr/vD9BuSDViPLM4en0YGAmxXx77
	FA4WnZRA==
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr85385871cf.5.1797593984085;
        Fri, 18 Dec 2026 03:39:44 -0800 (PST)
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr85385511cf.5.1797593983550;
        Fri, 18 Dec 2026 03:39:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c63c0cddsm40159066b.46.2026.12.18.03.39.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:39:42 -0800 (PST)
Message-ID: <e25346c7-7a22-4255-a36b-a05bcd824563@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:39:41 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: build the Ayaneo Pocket DS DTB
To: azkali.limited@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-pocketds-fixes-v1-0-3768eb15af77@gmail.com>
 <20261217-pocketds-fixes-v1-1-3768eb15af77@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-pocketds-fixes-v1-1-3768eb15af77@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b251b80 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=4LLve6W1RdMJNvfSkdwA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXwT8i4IQ3Spq+
 bssmNQ0CJVrL3faWgbhmgKyrY7QmIBq9whldWJ9b0ehVj1iI1qaP4KqANi2pbvufbjTiYGJhR1p
 oViFOt/U1dgjCIfXCCyeOhM/Hf9MVi8=
X-Proofpoint-GUID: 4SNVvWdOiOWs8yQOSEMDCa-AyqCur2e3
X-Proofpoint-ORIG-GUID: 4SNVvWdOiOWs8yQOSEMDCa-AyqCur2e3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXwJQnBjmXU/kD
 AAC8chYiyfxBqidGCVnS5boe3FgdEz5qjnP0TnqePS62ns6YN3KOIBJh4/MLqSWwbYqeyKS/L6F
 x04R/TOr3vJugBag30YNt4/9D8ghR6RbChvbAzz2Bq6SA971FJ50JcJwrCnWrsT+KqSFB9mH3sC
 aJJz4w8c5SLPWXL9O3iYRafDQa4FH7naiHm0GUJti4Zn0VfQ70eLRfKYg2dAwXeA3kJ3ow4R2sc
 On7WNf4R9ZgTs0LdwwSi6c+i/bCa4db4X3o1cpKUF1ESc0afsNE8n9cO+gDIfD/FmzLJNvHa1zb
 VWnNJSCMKPQHp+iLEfk4MP/MfKlWUy7lct895QVQWY/ZbLuHTgnU1Ffr+NmnAovsctAxGOEHniV
 CHyxQ8sMUj8++a9lr93NvkdErsGRQ7ZRW6AwOrKBxvh35WsDEA1dxCL6JOexC0KNmv3bWKlwQlZ
 ApxrI3gmhT70EgaP3GQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

On 12/17/26 5:13 PM, Alexandre Hamamdjian via B4 Relay wrote:
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> 
> qcs8550-ayaneo-pocket-ds.dts was added without its Makefile entry, so
> the DTB is never built or installed. Add it.
> 
> Fixes: b1d387319cdf ("arm64: dts: qcom: qcs8550: add basic devicetree for Ayaneo Pocket DS gaming console")
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
