Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228121;
	b=joWUHtx1AzZ4BRucbWb4OIxyE15A5BddE/Ts9X/VOE2MBtISMoZmEA2QR0AdQsZn0neS
	 hK9tFroTBBnOzi1YAnX2LtnY2hqjm1W5ZVIQjkYXXHCbLzwrcWndrQV4e6dIZCK4tXaB7
	 4o8gxQObv+eCpUo58ctE9ovsMQg3sFZeyuzpc4JPeYoUcYA0E4Em7uAVKXrGQNzqLURMX
	 v2li6zOvkJadfEsjRUZNICftslbEjolbv/IJz58dhDHF6aL/Y7XKEuASu2nSA19Kxu5wP
	 a6HWBM5M9dMhAgaJyYrqn2UG3R9IHtPHU2K96KLiHt6yI6GY5Y5djrQCTVM2XAkG2yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228121;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y+FfKQiX+fBR2H2Gbk82bZ7VaTkdIEcpWJ/HElxB4rc=;
	b=who56rpz2kZoHEioQjoBYw3vkW+ImfdqiwHPOIA9C3xC/HCE5sSILiYvnZ012jFKvzCg
	 DaYBQzoEcSbIIUUKyHXlhU7JfcgIIbVO/kNmHQRtHuCtTKXIRTO2YsQO8xmcwN/4g4af6
	 /3eqP0nmRYKGhZebqebsP5ZiF+zbiUd0YdssbuK9zyX+tvWn6AqavZOUK8Y4wWX+IPftM
	 zvVQItaulbXbQp2sHgqqhY9g4GQVUZNmjilopzR27kuC/w8qJBFUF99NL9Ndi06+w910O
	 xpEETskkWk4p8uak6I9m4+8LkNbuDKTJ0dkUTQ+mhiRRktnflKJo38cTpAw7P50ft0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erp7SYeF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlEuwP2p;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9A6606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 16:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB9A6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erp7SYeF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlEuwP2p
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQIrL3414229
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 16:15:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y+FfKQiX+fBR2H2Gbk82bZ7VaTkdIEcpWJ/HElxB4rc=; b=erp7SYeFbxCzW06u
	6MNlOgxxZBOSLrRNvJYql6jhEdcjyuuYcaSh36Iw6TR3St1RVz5ZZEzvzVKHwE7v
	LlAjwoctKx+rgk/YyM4YFnOD1Lv/TsLEHtLDajwX2A0YSvKwxna3GnVl5ybM1otZ
	DD1n1g+tnfu7EcXQ3TIx1/LZ3bjmISorBGA7x9fZEAqMGK1khP8ZN3efylNcRV31
	tY2iWsaCsUy30krP3D60r+bmJNvQlyuNt6MBx4To8dLOlxKsREmbPAAc4//MPd/v
	n1i+JrsHFlzXM0kF43I3rw0G6yJLSqA0iRdrbE6SScBXkt134gCy0q7zwBkeMmFE
	WsuxJQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9egqkb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 16:15:19 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0099faf4fso29024e0c.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 08:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228119; x=1796832919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+FfKQiX+fBR2H2Gbk82bZ7VaTkdIEcpWJ/HElxB4rc=;
        b=QlEuwP2pmangarKhDP/pWz9PosPH2Tc/tZmdIZf8MZgmBe4ngnH7Htd7vNY414/aBc
         rWx6ZwTUNrn5/ocYIrnuEqpQEHPQe5K7Oyx1vvHQZ3BHG8S1xCqF/83E1hvbudFpMwcC
         2ydpi6J4+Tzf+JXIfPllQPw+Bl84xvflocs4r0oOwCMbpPIUMuZ/R26QHXfryEqFFEZb
         zwls6yJYl/ZdxQG/Xa+pVxUhJFNZ1tfO/ZfvkORlDHsDXoSuMpRrqJdhzDK6w1eEGuZv
         ifpUXavamUfj19pMZC42gx4ez3NvbD9AOyZtP5OTvBZY7qiSuZ+YeAXfmH1eZXjPatrm
         IT+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228119; x=1796832919;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+FfKQiX+fBR2H2Gbk82bZ7VaTkdIEcpWJ/HElxB4rc=;
        b=LeCHWvjpno+uJlhMr9ijn7+j/G38GwBWAUygZry5d5M0qANt7r9UxN12TSVfsTJMS9
         Cs8y81+KUtcvLI9juvNKrrH6VXeCSb3ROnPt1ww6mNtNmoHIWN6VaPkGNuFijArhfqzo
         fe2tooD4qJt3xmnEPmBrr3TvE0A/nnP+eKcRp2A1vt8aXpy70FP/dmcJ5Li3YGdR9FNr
         Y4rMNn7BA740ZHGbPFPCo30YqlVrec/e6YATQxKVd6N9LSBofdFC6qaAILhOfch+UFPN
         thcM7j+V77xG0DWYXzsnH6yUtE9mBB7LOags2EltJIoRvG8fCijn2v2vmAXnaPUiN7R0
         j5Nw==
X-Forwarded-Encrypted: i=1; AL+hErE3KKI1NLx9WPfTT01jcGudiP9x2lkAMmWqgYab0Y9Y7Kgpj0YVXbyET8d9BGXZ9tvXTDd/trsHCJ8H+lkV@vger.kernel.org
X-Gm-Message-State: APuU4Z9/6wE+YmEPebS4JPx1S26mOKOQm/SZaGSg5uDvvvqgNdbySST9
	FSw/P3La9s7ybWv2wY545s0sFQasWnuDBrQBJDIkXUp11p1d9/Jnq2AmZuE1mOdalbNu/4cL5hr
	rS+QzzUub07X6UkZgpH7X2JsCW3CouE+6iLvBJ5WBSWvdQhISq670pYgHSmrz7xtezvnI
X-Gm-Gg: AZFdTZcHcpojbD+M9ZDN3BOyCzaswCn+LZESh2XOGkrW7PO8i4B/EqvEXj3d0WNMrf3
	9ItWWzEb4W/iv/KbrZFtIwPXqcpU1A0A4mtA7SLknLAYbzNaJC3JCNn8JcELua+q8p+v7nOwll0
	XLIKARyktGiqfVnJZ1zvQ8TmIYwWAjXzTh85PChmuesX/VSwuJ7V++RkMGDvFTZMdkShBH0XFZj
	VourZTjH+/59iQtIYBFnVJjUpjG/fcCjdiCcYFKoifdQ6nNZaXsOWhM/pzaMCI1OxIzbHj/WVL6
	S6+SG64Vm9q0GEU9dCzErJt1RB9sLsaHgDVP9BPRpOpKQadjnhiqcOXvyZ8OQ9siBm7LLQPEJDc
	QruBzJwoT30MuFfNIxKh1Er8UcqIJjlx+3IfruSabcLZ7ss3121YH0Ak63ldQfBw+VAMpjA==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr29709936e0c.1.1796228118669;
        Wed, 02 Dec 2026 08:15:18 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr29709874e0c.1.1796228118277;
        Wed, 02 Dec 2026 08:15:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68887sm1391871466b.20.2026.12.02.08.15.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:15:17 -0800 (PST)
Message-ID: <28316948-3d48-4b81-9203-06518d9454e3@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:15:15 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: lemans: Enable audio over
 DISPLAY-PORT dp0
To: Karthik S <karthik.s@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Kumar Anurag <kumar.singh@oss.qualcomm.com>
References: <20261026124151.1086275-1-karthik.s@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261026124151.1086275-1-karthik.s@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NCBTYWx0ZWRfX07aWFIdVg0S5
 6YIeCx4JU2QgRzMxEBg5v/q0MXpyn+HKX31CBWjxNe6GiwjMpyVWPhuQ/XYl3XSXyTb3XFCN2/A
 nDOpyCPS/gtzWCvKlLsnbv1la8HaoX4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NCBTYWx0ZWRfX0r0A4JLVKFK/
 apg287HFm8oCz+PQcdrEHAW0MajJhnD+dNT7Y0rwPV52/McLtxD4z9xBKKyl6nXZ/RuMLDTzYo4
 nTb3PiPzMNxtsEPD5ZN+iaalbxPs2E/vsMeqtELwXPM9D3gmvtWw0rpbMxeFICjm5rf4fxw3oFC
 LLRHVpjGLefHqTNGfXvZU2LMs9nHEeYTaXUjC0Up5n+FCIVxn/YC5zVsMaMGN/f5+1Vte4fISWo
 W9M5bukDBLe9IPCdq7pK7Q1pesqjae1g3P69ctkeCzLSKbpO8YNXNpcCUT24gAczj2ltJOG/3DL
 tcGgwTwFYjYEfxacmaiiPAQUXYm73wgB6zETo/Weq7O+N5/i/YDj+7tjumn4HGdeaNtcj0344Xw
 aTfCe6D+ggLIwXyc1RkwTmspsWEgswUZhNf5RQ5wP+kgxJaDdpp6VFOY7r5p07aztJox/w3BvRB
 8kG3li+/UYkbm6kiRxw==
X-Proofpoint-GUID: K5ewxtl1NYvaIKnhZMIfDbI2L2wgpzex
X-Proofpoint-ORIG-GUID: K5ewxtl1NYvaIKnhZMIfDbI2L2wgpzex
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b104417 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=wFFLIXNFJxrFBD_84vAA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020064

On 10/26/26 1:41 PM, Karthik S wrote:
> Add dailink for DISPLAY-PORT to enable audio functionality on edp0.

*e*DP0?

And why only port 0?

Konrad
