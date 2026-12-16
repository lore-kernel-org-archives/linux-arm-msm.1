Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424195;
	b=E8f5Mzvp9alWS4rltYlD5hw+VghjArgwDTdYrjH3WDuMcFLTtVoi7leddnhHlWVoyYi7
	 ZQxMy/ZwyHAhk2Ltqd0Plow0+xm7y+L6eroTA+0IIfEsVp58a1tRx6Pa/JI7rC0fPslrH
	 Rt3WF5z45BJtybROTCScGiiYGxeCrx3lx4De0iqu/QV9sHTh//seZbi7hwGEbx9Elk7lb
	 IicYUPA9ZDzW8MiY6Crcju6bhWui/E2irNST3o5lzBx+TmfjFLbsFUdQjCoOsLbkhnxgU
	 OBYwqw9gOyyAmSLRrsK9G/VT8UCqWEekGXjKOi49KMRnoTHs9M9Dnp9nJm0g+7okQWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424195;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rfEvUY0+gmtfRo3LgaMCe8jskmfGT/Dm+3nzd9m0D1g=;
	b=JsoYkpTpbYs6js8tv0iCqFTEPpNhkLOtrxc8Xxv0T5fG4H64Ok0JanNQ18ioTdv7RIzM
	 eE7GLpaCbOY627vmaKpVXENFV64x/6eOpScQCPCCLZqBd/Ua8UWUWJojn788gl4eWW6Lz
	 53dyHu7TtZdGPZr9+9xU5m/5uyeYLglZlVc7mDE4Y+rUs4zFKW+yGiLxOvbB51S+qMxpt
	 zfek/l0KDvazxcFQUsh8RwjtpVekflZoEd0zDnmlEEgdtOZbaLf2wjSRJMzD/6K+zGPO/
	 xvq1dXsMOPxfQ7dIA13dVflzckxGEK+MxtPkBcNJn8hfnLfdIKqSral2haj4OMkoNPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bG2gUHV1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DhchVZ31;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F755606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F755606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bG2gUHV1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DhchVZ31
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbf8N900153
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:29:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rfEvUY0+gmtfRo3LgaMCe8jskmfGT/Dm+3nzd9m0D1g=; b=bG2gUHV1ITMf9zU3
	vwcM88VHzQFY7SSVo7EKQd041fEB16kHRaE31YL8EONo0hI05iwJMJ9sxKPTz0dv
	2v3/fMH7x9MZ4mYWOAGsQ+oqjpgo0oVb7pfkCjMaxkK/HlaRi2L50AieaDIt6RCi
	bt7PEQulBKn9mU75v23ZLJca8WBh4/Feg+Vqv4MTW/7b6HFr01yMLsVOJXlbyEVC
	Twmi6sPrbRF4hxk6L7WgNgZj42+RIXrSXrldGWB+QI+ZS/fpgYECbEZzjdep+D7J
	TvRzo0hnddsEoxOoROHmRblGv8EX6H7NSz8quEkS/VwWtOhnXacp0EnPCzaVZH4u
	L87rDw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1st5w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:29:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso2703111cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424194; x=1798028994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rfEvUY0+gmtfRo3LgaMCe8jskmfGT/Dm+3nzd9m0D1g=;
        b=DhchVZ31SRt8FVIREwDzE6siY/y5QbUyIBRkDtIr6pd/fQvbjMh1CzdWwQFJnsXrAd
         jpP9lhpoYlI3N9NkgHYB7xw0/VIlMH6H5vH1F/zWJ10yriH7nrfILUbJq4pCQbFy8Sg9
         S173k47sZquJ4Khsa/SLSoEcHtvmMqYqBM9v5xEWZQtwv+8wcdz85S1i+aQ8+7bhmCvu
         LDPAXb6YunLlEVUsGDDCYHGFubScCu9AJmU+zDGZRscuY9x829QQ2ftgl0S+5FNdtLgT
         SEAygCWMdKSybgIiPqYI9pwe/JrecI3XQhP0N8Fryhcxt8PxKZ9xnwVfKsxBaCAi/hrW
         ArFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424194; x=1798028994;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rfEvUY0+gmtfRo3LgaMCe8jskmfGT/Dm+3nzd9m0D1g=;
        b=Gw56w0Q9EWu27EFWb/9lp6Y9TzGtfqu2ZRAPMlItA37j+b6TQJ+ADS+T0aqQy/OGNh
         dNMiQ0/P/YjJEIF/Puqbwmg8/ZHxQIErdm3wEvlzWv16L+nb6cys3Yl0+g7PQoKQrHAc
         8OdIUvBtL1YivCIlG/kXoA31EYaStCyRKEdyFhMJlRYpXbtjuz8/yDtih/yFPr4SCSnr
         sy9vKDUXqWVXqQo+r9wx5byNi1tJjky+olXhPf4aRY7CUbMMFsV0wJFCbCKaf0T1L9Sg
         uy8cGCMsvaBC66cTVomulfoZEcjaTeyrf4YPQbuzui6KIQV9GXrXs8Xb77h9qduPOP2h
         aTRw==
X-Gm-Message-State: AB4q+uF3oPxPsJfVtcyeQIgefrwYNKzbI1VXBaPufnOY6/uvpEOZbGf6
	qG+PSFdvK0I6Yi1HiIipiy1aae7LWMXZrm92X6KsltBePwQpYLNaXwNnaq0N8SGIX4uRElD9Lph
	ovcu3R+4+8ItG9Cr6hEKz7PJ4cKzBq0VgonJH3QSt7jNSkE/G3wivYEEnn+cXnkFth3BB
X-Gm-Gg: AZFdTZeiv9b8OB3U6yv4PjHAJSCvTKk4pUTo6dpxsuzLTP+2yik+kl/bZ8twyrQg6r/
	yOql/h/sKmGf/fmanc72rNZxZ6QUWQqSGNxRAAukFRNaC4+8pCOjQJ4De/jeLDoQo6MzVw7f8+q
	BfBGZLh9HySdsuw52DacW+NzSXtk0qBeBjtR5fDsMDMONAjd55VGCcZM6p/KqvwGhwuQd2sIiC9
	P7JQSKL0SOI7+chBm28o0f6NvIx2F6cKxB1lk1CnpRodcZpsACP8AHtxFMQR6vJIOBwa8OJFmnz
	hsiGO/53cG8rGWrxTDNTKlUFFUtX3QO9jMcTo9FW9to28GaOg1vplxQxgeq1kV5nesrPRx2tI6c
	YjDPXJFFy95BtJ61/UkNLjL1dic9NgdYf9W8tPzzToIsvvLDOt3+rjPf3mKoygHajqFJtKVNaLp
	h2EzDdow==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr42681601cf.3.1797424193647;
        Wed, 16 Dec 2026 04:29:53 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr42681041cf.3.1797424192957;
        Wed, 16 Dec 2026 04:29:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567895047bsm50196566b.51.2026.12.16.04.29.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:29:52 -0800 (PST)
Message-ID: <a063cbb6-59f9-47e6-8510-cca5a5185ea2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:29:49 +0100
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
Subject: Re: [PATCH v2 3/7] arm64: dts: qcom: Add Purwa IdeaCentre Mini
 01Q8X10
To: jens.glathe@oldschoolsolutions.biz,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-3-83980f537640@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-3-83980f537640@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX5j9rOoSup4/Z
 QaX3FFLGyoKHHHzGbyKN+ofP/M6sM21MaOHj8j5wrxBOYG54myhVMGbdP2g657C9DB/D7sjluiT
 1ipKyroRav2tZO/1goHyuic+oTQPCq6YaZyYgovUow0q6g5SJxZHHK4M/8PlRWrw0iOSC+6X5x5
 Ihh/F6o5X0KWZBkIEfoDtbaJ0l+OTGnxokaGyIDqWPubo8vgSoouxprpOQDVYc4DDDuJUoDQz8c
 eInI1Tzr678cpV5aBacdw/bAQZZEO6g9IUljBxv4n4wS+FaalxQgLIISJgc8L0NnXGBBDk06g70
 Gc24HmFEueJYMpsmt+BiM/A15eqwt+tsOOq+Y2o8Ww7rRB+qjBMmw2t/tyCYsV109EffWqV8j7+
 U/NpuTMQnmjysTrVAkAUPdYSpQqbGWs+bS5rSEWXgkttc1rm1AoZVLHTtnyu4bY5ngNB0AgK1qM
 FQq4gHoqdcI29KH0Fpw==
X-Proofpoint-ORIG-GUID: TZi32abt7Bc13fNhv_NW6ev1mC8PwCrB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX2598zCHUlpMJ
 jbE9AzGCn7xWJh2buy2eVJVpOTbNV+NQo6twiSkJ2JkZ5bVH6sPn+N3DxBFhQwAya0oS/DlJDk1
 KsWQEqyQOhgC3Vd5GrIDYPY2NaDi2k8=
X-Proofpoint-GUID: TZi32abt7Bc13fNhv_NW6ev1mC8PwCrB
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b228442 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gxl3bz0cAAAA:8 a=EUspDBNiAAAA:8 a=ppc-KcD4Xwl-UDOlg3sA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> Add the Purwa SKU of the Lenovo IdeaCentre Mini 01Q8X10. The chassis is
> described by the common x1-lenovo-ideacentre-mini-01q8x10.dtsi; this
> file supplies the Purwa SoC include, firmware paths, and removes the
> PMC8380_6 nodes (including its thermal zone and die temperature ADC
> channel) that are absent on this board.
> 
> Also build the EL2 variant of the DTB, as is done for the Purwa IoT EVK.
> 
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
