Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246822;
	b=QeDuwQcFjRW7bqmcI1MFUYmzFoD5gUQm5X4HfD46SMn6c3ZLp0k2BD1Rcx1aZJF408Sr
	 ohe9bOfqYqEqA9/rIwIjaSwZXxcgIDUByy+JDh7rNhnyuSmdmc7XtJmePkQmJqhZrMvko
	 0Nco5OZZ26fatQH36bEbI3Zai0C9iOPUBNjXXNAWeaROA72RbtXRB3/ZKytqcbG90NVyh
	 DKNqeJ8gPeV1sfVr4um1r1SnK/bCZXfIWytl8bd5G/RWjEIffswikrqbF9DcT9UZvc4oA
	 bXGekI9fDLtfNxhUZ3eyJTXrAuacneh8b0mi5yetRNGk+ZxVsKkl43NVTkkWExurYBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=;
	b=TpPGinf5y9DqyxZhNr5TQWngvGt0AI6Fn46Yg8Ms7dmj70Z+EgXOH9eADreSY/uugsgb
	 r89QSyh5fc9dnbjEf8D8N6ZQphNurGvsphSxrZGguUDlG1J1QEvRVKKEyMMqkW86naGAe
	 yqmb8Z1pjIBXf8w3FCPbZ6sIJ45FTHHI/NJlUjAgIcRX6xF15eKY94cgin0ICcDsaTnbY
	 w7XzHd1Vm0RxmmHNquYoWgZEz7tw8xXvH46NUCLKUrsi363o/Y5bb5K++PhB+1owjm2mf
	 yK8/9r2jCDCqFPD3FbbfY66jSGXVzggOtiPRZ9/9AqVgWTtpN55iat98fjHVtyXf8FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kp9VZ8Ha;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLIjVrMM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144CF606A33E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144CF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kp9VZ8Ha;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLIjVrMM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhJ6B3230427
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:13:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=; b=kp9VZ8HabGxDZRuS
	CJ6kwK5YIZwTwAcnpSt6ToZeJ8B1MynaSX1wOgPpHbmbZPLZrl1tyHNE0ZP+hyBU
	sJ5tF7pEpv28pvr/6zbVITl+0dOJX/G6EiukmmQykyWo4eZncKs7eoCo3qysAWpk
	DtXDQhmf+2svW/Z3XfBxGybz39TojfGxnYFpkrzWmR3qsPWw8d0ktYzI802z7Rhr
	mWO6hOmCCxY8P86UmDFCs/ahDtTUsc+tUw0B1VGLn3eCZo2tdiPwL+rkGm9djOLS
	wKoYPNMLPaljC7uBBtNH6600EHd9swzH8UKagHyQ80LuBvLsM2C8X5sWZy+WxhKo
	Zv95RA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98hf9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:13:41 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-73a1cf1638fso130770137.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246820; x=1797851620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=;
        b=OLIjVrMMbfKyHv2RX54dhaxS3KWnzy3S4+87jfhozvFWVavPgGCBorrlbiGR7YgM1G
         ZZ4AiFssoDDSkN97zbjKXdsj+8NmKKvazgzTHRIux/LhnKJPoRIq9NkyXLn/+Ya/ALa9
         J8SXgsacLoyCLkamQpB3p6lNbNnWw6JcZrSpc7HKMGjdFlbnBKDF8WIE8JyPqidzxwcD
         tXaMp0/zpew9syJakqjv0oUNsrQn+OI9TpL9ighy1t4UmLB+n/oBKHdA0cC/D7VhlnbC
         Ji3ahuGYkfUUq2/49nEgam7S+b2TDhzMFfAsHOZmDtmLrrjXeLEIPeMWcJb7Pp4+/wvd
         t5RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246820; x=1797851620;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=;
        b=zBVxmknO3fBu9aftSjZxiAK+sMhnXfQPUtK5Bp1wxcWveq7iUjXAoIYyeuAaujwWFj
         KExADUsi2AYliVl3n8800Tdkf+YlAwMwPUqUT3WE58mfh2RT+vLl3Aoke7hjoOZF0gOz
         TjhUFMrWsN9DvoQC+vFdWHn/FDxyyWJTh+VB3LGgRANA0ui66kh+AhDdrlcqfqaimEYD
         Tzsrf9/K2dSO+cUax6hZGNDsaUQX/TSfPftUOxOuN1sBS2npnQvPo5lneul0c2BS0lts
         uN/gNCIuY3cpA2sWuKMeC+wP5yg4TsIJ2xZjFus5eHZLYJWcgzov89iHfyoI061f1gc4
         dVOw==
X-Forwarded-Encrypted: i=1; AL+hErHcuW1xccPf1AQ+eMynemirchMw/eTMRrCG0MccvvQsm4DaCQz0pIcRy6Lou74TdhCX4WkQtdpxIKBpb3cO@vger.kernel.org
X-Gm-Message-State: AB4q+uHo71ZUASr//7YhIfPtfLFX9UxbLwJdCAQ7ltbUoTMOeoTQKgVH
	8G/+o8sCJQvQmdJ3vCcZrNkQ/zwRrfLRhTYtw81QHxvwSFwGd4IT3ssvR8F2VRnV+1B/q4+IgAb
	WIyhTgsNPyO57hZnoFpM5Z9KUo8AfvefjDKovgdu0inI9dD/QD0rEsk5JFjeKDX21das/
X-Gm-Gg: AZFdTZclFAwhuG+CBBkOUBdFSECyDy0HAnWC4NKug35YZRP8l+stqehuQ5wJmgDqpAp
	LONrNAJn6RwVH72wq7e6ygn7x6aMhLXP79QaA7zSIlLV03QGyLs0OrEyyWu7SIvOZO8ScR9oQYr
	LAv24dqgwJYDY0RgaAXhuP005Yb8+DLqATVmaSqhvQ0eGoH6dNNbZNsP5wiqJUVccLgDOpxtbAK
	jf6orUUEJ8KcpyyhQd5J3BqpbKohyLUYg0hLGm3VSqGOLhxFfuCZIsmo9HjU7fPs8Z+Ajl5izOJ
	cjJtpZRWzhy11BdrRcz0qE1V2lh+k8BPrYsIxOORjBJsm54y4i+2MmRWlfwDrm6IARPDotWeldr
	WpYBlGxLiZa8jWgvy2xEwifnKPSvnbneGdz/Kzj3ScuycKwyAW6aTapESNbFFirFyh3/owh4=
X-Received: by 2002:a05:6122:c107:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f17c966a52mr3191121e0c.2.1797246820080;
        Mon, 14 Dec 2026 03:13:40 -0800 (PST)
X-Received: by 2002:a05:6122:c107:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f17c966a52mr3191093e0c.2.1797246819583;
        Mon, 14 Dec 2026 03:13:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm169988766b.52.2026.12.14.03.13.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:13:38 -0800 (PST)
Message-ID: <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:13:36 +0100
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
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Doug Anderson <dianders@chromium.org>, Michal Simek <michal.simek@amd.com>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        Julius Werner <jwerner@chromium.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>,
        Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        Chen-Yu Tsai <wenst@chromium.org>, Will Deacon <will@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org,
        Catalin Marinas <catalin.marinas@arm.com>,
        Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org,
        Saravana Kannan <saravanak@kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        cros-qcom-dts-watchers@chromium.org
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
 <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
 <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fcf65 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=cm27Pg_UAAAA:8 a=jDBUbZaDFEpTUDD5nVEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: Ibr8vGKTu3t8vHWIMBAN1SeQ62olqwmb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX+VNMtOrO+xtv
 AxPzDrj8Mhq54vG81HjKTX05RWjWe0Ox5f9xQjc0tyP+NV9KWPwta0eOcW4jqOro8OzTsJTZeW2
 4T+PSV/b5DgN8zjDZzRzjDHS2V7fST0Xg1RdUHu+1dStoLvpnBeKRWi4Xj0n5DRWiJgkwPsyxXz
 VsSOpNwpkjzUZ8Zw4rBda27pkdN+UdORiZOe4C7EED3l/NLrxMHsxmihw5URzcQSvl2Dq8PSwMO
 0LaKnM/Z3vlnNft7/isLULy9IdN1sYxWftO16o/TkCQyKrm9MY9nHdtAIMuRxpyusenQbEFHTCV
 6b+FL9/A/m+aZKQCQC3rDwQ7lozPaISJw/dFIsTQv0BesBlfP+oMGnyBF2VlrStnzbMufPv2tFJ
 kq1hz0k2Ypeog+hgulfmjk9m54RMr5Q1yYntsvsO/mrgAtTs5H2P7GxI01rvuM7f76ZqSVqGPzK
 kVHEKGDLF3JSvOzH6jQ==
X-Proofpoint-ORIG-GUID: Ibr8vGKTu3t8vHWIMBAN1SeQ62olqwmb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX8bsGdPWFzDtI
 VOWO4mykqxk0J30W4UM99vAuUg/J8jusKobmlzKyd0VisTW0ks5dF+vamzRiRCoXyJVs/Ra1Tpo
 Cy66NrsXUby+PMPLmadNuFZAdFP8EZE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044

On 11/30/26 11:48 PM, Doug Anderson wrote:
> Konrad,
> 
> On Fri, Nov 27, 2026 at 4:13 AM Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 11/13/26 10:09 PM, Douglas Anderson wrote:
>>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
>>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
>>> FIT image to be built with:
>>>
>>>   make \
>>>     FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>>>     FIT_COMPRESSION=lz4 \
>>>     FIT_FACTOR_DTBS=1 \
>>>     image.fit
>>>
>>> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
>>> FIT image matching what downstream ChromeOS build scripts
>>> programmatically generate, makes it easy to use `fdtfactor` on the
>>> Trogdor kernel image, serves as a template for future Chromebooks (which
>>> could encode board/SKU matching metadata in configuration match subnodes
>>> rather than combinatorial `compatible` strings), and helps community
>>> users building upstream kernels for `sc7180-trogdor` devices.
>>>
>>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>>> ---
>>
>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Thanks for the Ack! One thing I just realized is that I messed up and
> totally disregarded Michal's feedback from v1 [1], where he said:
> 
>> I would consider in this case to put it to any folder. There are a lot of
>> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO better
>> structure.
> 
> I don't have a strong opinion either way. Do you? If I put it in a
> sub-folder, do you have an opinion of what you'd like it called?

I'm not quite sure what's the subfolder supposed to do here - just
hold the ITS file?

Konrad
