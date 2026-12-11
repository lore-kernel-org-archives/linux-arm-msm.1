Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997964;
	b=nA/Ig4A+Wr0cEURY4B6z2usJVAQpYki4pVL+klgplnuO5telLpqsCQepb0UfxQvmY1Bm
	 vzMqbnBhiA4QuqanI0O7KokomrqoRx9rBrGNlJEZzfiTzhp4GL2hUXFhTJ0LOb6QNMUmd
	 41hZimhdHPUsDNtb8rhICvKSmjvFAKsY9mhZlkQ/xsvxyu6xwPuTafu3u4i+33hOs/h+9
	 eKuWzyOMPWcfOxRLC547LVlE9HIHrrzvoKD3CAwOPzC2GIwbkUdk/gyCtaEJ7bpWRXkvg
	 lclcnRW0YxNdG9uwusaDqvys7Am/e+V7OmQFcHQylMkSK9UYoevzy4JPSzRcjUj3b+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
	b=R48jZ8l7wtx6UuKcUWtxT2xP+OmdDZHi0oMVy9iuGA0QEIC1DUu2HU5qWjxfBGVoXPQ9
	 0jyEoL3IfiOGV4lLt8orvuF8Z+y8CWuUjVjA4vGnOZUEqsoHL8uq6Z2OQ8J+OXmSlPfQh
	 VsAmT/zM/07Uy/3hu/rDCN+K2hs3tTWGXVVy5E0mcNiqxWEuOqNmYoONRd1gHQ96MZ8YZ
	 t/nyfFsG05qx0CjqdcFE4sGqvKzxeAjYkw/1zP6b73A76MWwjtAg+V45VO69vFDpWsfdg
	 WQHCKIFx11auZ8SuwgYr++hwjFYkH4fDBuUSAYofcRYNxZKwV2K3yzM3y9nMFLWdwRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiPNpW1y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVSO+xng;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585E1606A690
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585E1606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiPNpW1y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVSO+xng
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p7Up130772
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:05:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=; b=BiPNpW1y89dMGND1
	gU8v/aPDAh4r8ae5zWoB0+8Dc/bvC+nEld1x+I2/cleVv7ksNm5KpZeQ2bdxjE2Z
	l25RgVJ25ZIjvv5qXMO2oTttJ3IQF1S1vj9CT0qADTlSnLEO2q/kEc/c8LCc3198
	P+dbqYmMHvcWDR6pbTOOkxLLgl7ceQBtRkecMcHqCbefyiYa3CdnrV58C0d7hNjh
	boiUXiF5AmKKiSIo2pPG1zVycpMB6EpqYtQRLnN3ybscQCvG1rGTxHUe6y5WZ4zw
	wf48apiN2x6VVtuFh6CpL2O9OIxPyQmLrlAzEQBuCZmoIY+dqHHEU2eLqwP0MzZd
	l+MZnA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hj49-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:05:58 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so51036e0c.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997958; x=1797602758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
        b=bVSO+xnghMKNnWXLlhDfsbvKJG+lBEC9eHXyepoqNw3ueVKFEMJQ7/dk08lU6fGHEf
         ioO8FkIV/WVFZ8NIJaOQXjxyNoTIaH3lCrmbcAaODIjVLjHC3BtumvDjlMi1P+daWbQ5
         8VqWJnyIDVGbIqcfECm9XVeMPJMSFaJ9lcLeMYg/343nwy7XbFUeMLNwSRdBwwe831iL
         iCN65nNPOtAkrP5L+N9os5/C9rzWgdgi+Ezg2Po+9QIUIDCoHN0LrU/ThZOKPI9QbYZ8
         a7mCltwdCuUCeLgqTnVDqsDjJM2A11L5DTFC/SMBdVbaC3Hd9MnC/W9wflONUxIrx93N
         kCpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997958; x=1797602758;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cwLqvb1BhK2D1BjMPdpt6wgIa6lsaMyDieoWGxM7dec=;
        b=OholT7gwbWZWp0RXB+Wc4MH0DWIa/coyidL1TqXr0URkT4Azsv3iS3xHa8vmpjHAr2
         srflw7gX1I7ShyhFQlinEP77USeGfTfFgkEI7Xyz8RtP6YmhvN+TQoVElDNpuIhcjghL
         IF8zghsBrE3T2E2j22HdK5PF9vV59G2YhW/+K6leoZEHKip7ynuntL9XiaY66BjXlLcW
         GEM74/du+On1p7IX/n6Mbc7T1pIC7pTc3B2l6xabt/bOMyeTGWCTYr+s4sLLL2ZROFNR
         Lhbu6JIQd6RrUaQZGV///ddsDMeJri8L1Jutnn8XPdZnX2ijKBX03flWeFKj0ha038JC
         970Q==
X-Forwarded-Encrypted: i=1; AL+hErGQSbDl0vAoaVy87NFHLVFcLAq5UP442IcFCYMPU3gCbFUCL3ysK1c0hLQKInheofKFyMm6+v2rtkbGVx8y@vger.kernel.org
X-Gm-Message-State: AB4q+uHwpXC8uuQEkAg3u/Wjp1akZFbUl73m+yu4qk164mtdx0HA5Qxj
	SYKgfJA/bGC9BCQHX1RhUHIxXQSsskiq1I2n9jROMUS8cIHFq0swYtrLZ7m9HdifoIeuQQmqQIh
	S5Zp/T1gOeozwLxcblOOSuRYrw5UPc6Ci8rWJVKj7OJIpcU8GiI3FqwSibABcoaKHKpTG
X-Gm-Gg: AZFdTZeaawCxHtXgU25J84GFoAuZA7MZaUCvrzin+I4+YHfkzIZ84NaM/7I1C7aQHq2
	cEbsvDiZ24fpOktS8oiadeFbfosZe0yWCzKUjTYGY+50wH6n185tzYLX3Af8oGeR+Ftwjti6LjT
	q9cdw37wDIJA4dsf67ADYoT7jyF+zhPz+dyYuzE9WhCGTWP9QKucWyv85JOpJ1xIzjH6IJF6sVj
	CxtV/K9aqmaDHYQRojPz5bkr17KDE7ddRl/syppSoSFtfqiEW0n6qHdpZSnETplCOGCjdqKaZXN
	vzFljNzGMkgGIJKMakF6Nj77jQuUfRFd9XIPZolN02hcXGsvNJpvhCcXIcGyoc/+Vs+M7b/sZty
	pWZaL1mNiESaRPHVuIfteVm2rAug2oasVbXc76vP5lqbOK+/gmWnJNKvTwr4R4cPdCbfupPs=
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr760281e0c.5.1796997957638;
        Fri, 11 Dec 2026 06:05:57 -0800 (PST)
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr760231e0c.5.1796997957167;
        Fri, 11 Dec 2026 06:05:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09509d0sm83371066b.22.2026.12.11.06.05.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:05:56 -0800 (PST)
Message-ID: <e0c66fee-addb-417a-a2fc-7246d161ea26@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:05:53 +0100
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
Subject: Re: [PATCH v2 07/10] arm64: dts: qcom: sm8250-lg-timelm: enable
 SW43103 panel
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-8-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-8-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX8Gj8ehAC1t8p
 R9BYA0UdtYc7MDotpvwT8oGggXZbegvQkClwm/stFY/1F38lntaN7vLxXQjMLn4VH6bqyV5O4hh
 fU7gRzPkUrdHFopFTGr1Etn3NEbPNVQ48YGnLK0aWIFBIrazuWmeJrRTkGHF62T2E8ySh/4HeW7
 D/4i5vWDkXII2ii0beQJPHB5mtOMPwUxrSjzGJwmaZHcYrtTnK2uNQtlCbTxUYfa/viGjFU0JOL
 tjockx7cN2ftPza79qN+Jv6eAk9bM7y2vekxpvfFdDoXTnNDKX3P+jEqGD20uAT9lvZP+mX8Bt8
 FD/slWsJ7ZoFMgC9utZX2Aino1S7GVl235zUcA2goWWPyvXDQ82gJ+a0ldQrK2ee01nXkhtG9ML
 63YaD0Q5EU9LC6PIneDzH+rhw5WuQYfhkNp2Ka7x7/pDg4BDqYJxQjX9X658IPkkW0aBeq383kh
 hW21jNpBzLXpwVhh8+A==
X-Proofpoint-ORIG-GUID: lQa7gB_7cpdhKefqSCk8H7fkDl6zz2Wu
X-Proofpoint-GUID: lQa7gB_7cpdhKefqSCk8H7fkDl6zz2Wu
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c0346 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=WFEntY7N4bXrkElhsh4A:9 a=QEXdDO2ut3YA:10
 a=3e4dQu4VzkYA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX5w8Vb+v728pb
 x8QC6aFOap5scixBMWKgKol35978eLMHR6QUKGIaVqfUUCZOplQ5iVNmh5NGP7XECq37fpO0/W1
 nYIcmYSsBfppZ1iaIp56mE1xu7oQBqA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Enable MDSS, DSI0, and its PHY. Attach the SW43103 panel with its power
> rails, enable and reset GPIOs, and four-lane DSI link.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
