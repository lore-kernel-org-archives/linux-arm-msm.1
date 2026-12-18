Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602127;
	b=v+Zs7KwHEQor2MZgUelw0ho60EIye1e3ToVQ6uA9fHTAhRBj8RkCgrSj/I1VYxT6GyxO
	 uBXg0rqZd8DwhObBkLu8jj7z2Zcrm4x6Eg3Z6rjtLGN3Zwff99qUPZsG0t784rJYkscON
	 /eNNU8FxEBOaxduCvsh4k5krAZJIBoxNJDT0PP7iLUUFpAErjRM6FLKPQd4QiaL074SFM
	 2Sxr+WdoqWBGLuR3KzOYF52sY+3d6bqy2o5lX7za/614UoFcZ+uTb/3uXRJOrf8ZHu3OO
	 9OZ8qGGwnScTFBVQFMMjhFYbnyeuG08UmseCsIBZ1rSIRoGjgLLTGvBv9X5jq+Cnx+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=42Ye+JaVCjOS5QcZYi8m+4+r64ApnxbkshT9DaG/BBY=;
	b=CYUHWMbkO7gp3V7DayVNoU23XfSCYdLQjqIgg99b7UwBfT9wW9wHEFRI11GEDEnuWArM
	 p4N78zc3VY54SN3JH2u0elVOj9elRegrFmxPvCwCVk0PWDmuhJb7jlcoCoVuyd2+BnKZd
	 HcnSGUIAiTxCTXTB8zdw48C2ntOSSY7rGjWDHeOnF3r5SGsQK7GLKtwC0rTTDgDMVBkQw
	 nQ+wYLJ5gRUuhElexx23dlsl4Y5uqQproizPVOVMVHKYOjeMJl16QOtE2BO4tUhZiM2s3
	 4y0MFwfJHUHc4S/VT5JOHAp5KC1QQkP8QwNLUPr/Aq4AZISDuP3imFjnY6cu/ibG+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DzNAEqnq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZmmYbHQR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CA1606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CA1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DzNAEqnq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZmmYbHQR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg1J91084150
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:55:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	42Ye+JaVCjOS5QcZYi8m+4+r64ApnxbkshT9DaG/BBY=; b=DzNAEqnq5CwewzpW
	71yqCPzT+GWPp9pW9/Ktp5XosvEpfhol1mntwuTJDt5CMatBx18ZvfezRVzYyq0B
	RTUCsQHeo0vrSZDd5wcqfx/k+G9+k+R5B0rlUtDLftvt/WYHSu2F9nraW0utRXyB
	TVozlbZgN5k2fOdsrRTMzKNrqZ7EdWXlHIFKDk32B/IXDFVJrHk4pqgrI2GaTIsK
	k+WR5i0oGbQiV6zz+cqNp9KnElVESwdPnTo6NqOMpQ+KHXvn0/V9hRXErntxRpM6
	aMWGgx40fQu4xKoNlPWxvfBeQdyKZ9SC76Luk7hT0pIf7nIUVekxNYc6eVVcu/bt
	DicQOQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hc0w0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:55:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b08c7a969so52302885a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602126; x=1798206926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42Ye+JaVCjOS5QcZYi8m+4+r64ApnxbkshT9DaG/BBY=;
        b=ZmmYbHQR0S6j9DchyYcerQ9fQWkse74u92X0RYdC1OUwWkp7ZEJ2NB0HlOStJD+JMt
         nuzjGbi5PHI+X7u/iO05IiKiDPv4n41bfYgUzpOHDfDjKwaGtrJgcOnB1VVgl3/y+6vV
         qG/y0CBUXsRtMeMTWDtjvj5RqsiBXX4gwU9qt4hETjXcIDaAQhwUqxPHu1LTX9QHS1yh
         rT5ZsxYKTVGMpWUL4UmW+nJpYqGHOdY/PheHlw10a2zNwhR7ITPFHd8mVO6b9H70YSZH
         skGaEAFe7TzoAs4SxtzJ1yAh7XEdfCHYPLSvPocrFKq9q7m+C5d3Dz3dHaPHlQMwO1dH
         ZoWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602126; x=1798206926;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42Ye+JaVCjOS5QcZYi8m+4+r64ApnxbkshT9DaG/BBY=;
        b=flvE4Z0TxEuP0ptbFSdQv2el0Exyndnlsb+SP2AKGnAwWTaqtq4A0f7o3t+n40dbBH
         E+rU10zWmkzgahRruFxhmkfHNg8gq2Phd9Zl9P5XQPfl6wl1/C9jQ08YL87AonAwojo7
         dp3vKBBcCsYIkSVxWsSBfunBGZEkZERaZRwcxSsSJm1UwMr8qZN74b/evBqhTT88QtFx
         Un6/A0kRb6Ocz67RljTgXLCtu6BpMYdiTN9n+oyQ4NUz5zxyaJPIODVKqihBKbnKftPq
         Bf/+wvy0ULKbuXjpQ34J/My1bBRwg3PFB63DugrtBnZq0oGUTfyNZM1k5Feza4Pr62UB
         QV8Q==
X-Forwarded-Encrypted: i=1; AL+hErHiywPOppBL/XCVFDP75MEb5uNNfFYvEK8YCDkKz+MjvfgrVFrIeJekEXsnGhdTWO50L1dFe6arbrZlWQm/@vger.kernel.org
X-Gm-Message-State: AB4q+uGtSdvunHmeklmWiUH0oJTMTC3YrFCsERZpxV8kO+S6nyBGYjMd
	uV5U7QOrTvcEFRS6pfOWi5FVxK4G51D/Z2JtkwTN7idMuCsS9sBgMWO7h8xm3c6oqWyw0j53Fwv
	CXUyDJh9iG2ceDRDpPWZ78Dk4kE+FjUqEVIplYM4DCHdpgJXLjGqoV63APMm1Bg0VbQOJ
X-Gm-Gg: AZFdTZeTCSbHQEseQIehKeeplmJuOahiPMJcRrVozxX5S3wk0kzI6NTs5Ju5aVuAlHJ
	dawPHvyd5ynoviJRyXS5z+naGmxFTe2CbU5xTh0LaFQFjUVjzA2RaxiRK9TTa88fUxkDrq6XZ81
	SDISUIHlUos4CJf5qmhQcTNTW69Q2o4W7A7mBdbGJNSaGWN1q944WVFqk5BVBFIL1/e3s/4UxzW
	BBz4w54Yz0eULiOOuuxj37ZM+okLzPKxGFBZnGpzuSXODRv6T5pAPJkxTL1cY2xJjePnjNCBeEm
	l+P3SBl9FJj1NFzg84I3nIhp7bafdQYWvrzYFfC4SbhQdTjonZVF2a6EkcrVnXxB+yZ6TOuL7TR
	YhVTWkX8VDRWjsNNpny5hjyaOWx0dJe1m4nPApDqQ0DrXxoLh1dfCiV+kZZ1R7ouuAJ/fCz7nRU
	YXST5AuA==
X-Received: by 2002:a05:620a:4894:b0:94e:49e3:cc15 with SMTP id af79cd13be357-94f0f9eb959mr1096070785a.2.1797602125723;
        Fri, 18 Dec 2026 05:55:25 -0800 (PST)
X-Received: by 2002:a05:620a:4894:b0:94e:49e3:cc15 with SMTP id af79cd13be357-94f0f9eb959mr1096066585a.2.1797602125231;
        Fri, 18 Dec 2026 05:55:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm3326898a12.10.2026.12.18.05.55.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:55:23 -0800 (PST)
Message-ID: <c45f46de-148e-4bcd-84d1-48d0c26d96fb@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:55:22 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: ipq5018: swap labels for mdio0
 and mdio1
To: george.moussalem@outlook.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jie Luo <jie.luo@oss.qualcomm.com>
Cc: =?UTF-8?Q?Dav=C3=AD=C3=B0_Steinn_Geirsson?= <david@dsg.is>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261208-ipq5018-mdio-swap-v2-0-04e695bff013@outlook.com>
 <20261208-ipq5018-mdio-swap-v2-2-04e695bff013@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-ipq5018-mdio-swap-v2-2-04e695bff013@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX2lr3CGbI2hEu
 s+Wwj9aJDiQQR/EkbUcOWXic1uXnSAMLatyvABqMod6NVdQpkzEYrTPUD1cGg9YcW7nVwIt0AXI
 GcHmMDfako1TAwY9ZrrQfskmc3LZ+szd4ZcaF4HgRmO97/pMwi4laBXhGYWPPJI0nZmkHcJB53C
 PF1uQKEcF7Nswlv+hTAQsXiNeED30mDj6TCwz5HXTUz8xTpIX6ga8hnEjSaaipTPKg615/7hhEB
 jvlsHYgtzAcr54PDm2G0NAH4iZ5Qiysyf6G9h+UFW37Fcg9xOsiITPpv5UobAW1G31zFUsnB+5N
 eIiVwkSDRPClxt0YnggbeS4B4OJ0aTZUwXG5pgB3EgqIsbUyMxf7dE1X7Hm5dlAFNH0II2w8GJF
 gwnh39lEVlspLKtSot91vm/dsfHcqlMrEnAy8TRGzPe4pPqfTBPU2rD2hc5A7ez9jAG0q4AwTZd
 P2dkKA9CrLAsOF280ew==
X-Proofpoint-ORIG-GUID: _tGzONaWX-2W_uhqPZ4fXDxFgG-QfotE
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b253b4e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=UqCG9HQmAAAA:8 a=EUspDBNiAAAA:8 a=WWQFUNGd85j635JlVwcA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX3HvlE5g9ZXrA
 5u79qOIkd7Y4bV5Q8LoxSvOKVX3UoGIZ60uf/otz16SgeXLhM+zScx+Z8zUTTdpvN8EiZtOlpvf
 FqLdS5iYdJpZVwABhQVlatXGKnywlgI=
X-Proofpoint-GUID: _tGzONaWX-2W_uhqPZ4fXDxFgG-QfotE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055

On 12/8/26 5:59 AM, George Moussalem via B4 Relay wrote:
> From: George Moussalem <george.moussalem@outlook.com>
> 
> Match the labels for the MDIO controllers with the clock definitions as
> per the actual hardware datasheet.
> 
> Signed-off-by: George Moussalem <george.moussalem@outlook.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
