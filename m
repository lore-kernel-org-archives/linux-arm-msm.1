Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640177;
	b=svwjnC6UJEPPZUlyNmrnmuOpgbSeoOH+OKvrRwwRlKw9WuMlFN3ftQIKdi067APMKJC/
	 p0DNBhojSa+PvrJMuvZDf/SV5oArskJ8WYHYrJnxBch1FqT6t3Q6HJxBcjMUDkuEjcUTh
	 eG2zfYKemURFVqWXrxyLTAj5cV7gz4E6I1RYsNF9ycMCVNyG2KI+2rGxF8vwk9G7c7s4N
	 ojQWyj4YU71GrZhJu6sO8V3SjbUVOSd9AByFtUG2CUeYOBMAFlSdiSaHc+YF/QLZOABAv
	 g4/x04//msF7em7jp0QMeq6yW4L56AQy04cHhEUZRzxjj0R9pcgXgpr47fFXR16iBag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640177;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pnKSwTLmLe178R0xWWawXEKZXNOhGmWIk6FB8mHXOsw=;
	b=u+O+FRfWDiEbWR9iUe8MqCjR7g2RzWnVFoAh2W/SksrQCTfFQ3oO2WFVW5We6iQdOphy
	 efe0fr3eQxKX4oPSuak8tREkEj2W/IGVkNWvEBxNQiRImqsnU2bqiAmxsaeWQyF9iboj3
	 QkQvqUzb66FsNNk+6nkiwEw6iCTf0kLrjq8ekz2mFHd7x3qRvE/HVB4wXXkFs7en0x8aY
	 mQcZx63J0LNrYO4dARPfjDFMS1beyddjCaqc9fAj7OuAy8uy4hl/UJcoJL9jTin/x0GuY
	 QInbmAr5mwRYk9beF9H74l/JeQobJF4jYW3fcylN8JD9eUZrtSlOE3M4b9RFqvLr5Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aCEDU+zQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqXXvRfa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F314606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F314606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aCEDU+zQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqXXvRfa
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ4C62876567
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:42:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pnKSwTLmLe178R0xWWawXEKZXNOhGmWIk6FB8mHXOsw=; b=aCEDU+zQ63PX5Dc6
	wdDoxG2Ke4QVC5EN3UY61dQjMgaLT2rtGjQ/nnP//jw96C7P9/EPouw1oC2Ijh3g
	ScH9ukI5LdsVTGAWPXiW7jV0sjcEvFQ74dPzmkgONJ0OazGayEsQ5mXrCG78nf5f
	poghe2ENS2sKCUKHtUlUg/07CrbGgRTdep2wlY40w+GGiCiyzVthremhu4xQw9Lk
	kYL04kVJa9yl7pEpFZRgtW2Z/ffu9VWHtaXKDFTvaF9oDBRMkTA45eIylMMPTGpe
	JxKsPfKJw2QdW9rN7RFF1XSfo3FC0diCr9+w+bbIVJjeMaD/9cX8XYriD4LEbOzU
	z+NcLQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8763-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:42:55 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc6fc65ebso6236721cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640175; x=1797244975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pnKSwTLmLe178R0xWWawXEKZXNOhGmWIk6FB8mHXOsw=;
        b=aqXXvRfax79lLkSAsE2MNslkQFbXOe/564jWo9H0C4JuetdzlJZ/YJTqLZ2QXvuz/v
         3by5g0u7A0R3yGnpsbri/OIdajrIHiQlgNymScZcSz26cxOHfSc1k1Ad5ZAv00zw/oQU
         TA9EZY1ishjxBHjQrufGlNn9DAz8p62nqKns4O4GHCvSpTpD3cmafMqYdTNW0KMLVagG
         9G/MgV3v6E9q6HCnZ1VUG1sFRQulv375XGpVfgUXuMDq3PmDKnxSK5Z8jYe5eAfo+nRB
         Jj42useUDTNJ0v+XKJvV7i7dKITSXmSOnW0RhriUILiRpTGZDgA87iYJccEHrkfQMXMU
         4kQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640175; x=1797244975;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pnKSwTLmLe178R0xWWawXEKZXNOhGmWIk6FB8mHXOsw=;
        b=RwIopHNwHIG9rwwxNMhiIqNzqtBHaT2SWt+QHymXf0GE+JA27TAmiixiA2muLB+Th8
         hRs5QxNtm0OhsM5cRBFzy3isVDvh6IMQU5VhZvWg6NNSLgQ+o7OqiiMCmpORI2gu6ds5
         seChWf6pHwVzNR50kDaAkxJmtfamuqIu+Bj11QeAV8t7MUR43Wt3Q5piaaPKs8vs3GbI
         ywVsThEOuyGYVZr3RRjf6BwN9nBZPlZLCZped6morqjGIVXDexOy9CE9UsyLXlLmTulR
         0+AAADbd3LHfSAH0MnvzjVFVV9WMh2u++d7FJ1aK43KdschKMoPobR1mM93XXhnOtrUH
         5x4w==
X-Gm-Message-State: APuU4Z9OMSAihqE44jHgL4+WL8WzbMRxr4pAY42sxbEPim7pLx5eVdVH
	tplk1ZPgK7YBNEdMoKRrAWQi1vZ02AZ7qjk0CMp57AeJ6kgxii0PzZW12aVbVF3r0yMfdHHKmS2
	AF5QhnApnRKAS0mo3nC6t/0RHIInJwPn4ujeXQW9ItGLnTQnfFcfANb+feY+ATS8w9sjU
X-Gm-Gg: AZFdTZcPqOURmzs1CS46xORaPZMiY/VD0EKHb82O7NkeTbTosUL1cpu24osUthnTNPT
	HlEDqY1QZjI+PiuVDjLN6pR9vv7dFfOeCpsoTFQI9KUdUf3fZUq6CSJJVLi+9zPSlNCLOp3s7Oc
	XZGXZODhJO/fRwwG60vkNOSyqKvCrO2dmqfcp0ZffsF+vD8XlOO0C5i0Qf9ENiT6rfc6fARyWpd
	ZVbavriBxvRdJv9dA3NJ9EyAhonvTNw+RTS8KbXbK07nc1PBH/ZTh1nk+LI72HkaLr5ZfooI03O
	AKYabPusYMisUncNa3uLzKsbRkJkZ0IFG+VhiFq1aIaqwWc3zCUPpvEzozdFmmkDjOYQGGX6FKy
	3CMuUBi3IPWmOPsELJQuKD0T+EaH1AMJ2yFi6+8cKY7ApJsCZuimylc9uqBds7ScJcx5dog==
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr127290821cf.5.1796640174866;
        Mon, 07 Dec 2026 02:42:54 -0800 (PST)
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr127290481cf.5.1796640174234;
        Mon, 07 Dec 2026 02:42:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55157e3a1csm208494166b.4.2026.12.07.02.42.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:42:53 -0800 (PST)
Message-ID: <98fcf495-b9c9-48f0-82ba-6312fe2ee23d@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:42:50 +0100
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
Subject: Re: [PATCH v2 2/4] clk: qcom: camcc-eliza: Declare icc path
 dependency for TITAN_TOP_GDSC
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-2-9c7616480ce9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-2-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXzFpgTnYdLcJ9
 SqeYjttyanrY+bIKKQODOMAs08MYC+DGEPPuITJLxCkA7ASW/OFqrL/6vt4LNe7n9SDyHIYWvie
 PkSz6hgH616YWjwrEKXitJ6ckaRoSLY=
X-Proofpoint-ORIG-GUID: to5k_U54YDtCNA332k_omhAnQUwFsQsT
X-Proofpoint-GUID: to5k_U54YDtCNA332k_omhAnQUwFsQsT
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b168daf cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=eIcfODX2x5EmyAWHZnAA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX/tt0jTN9W9yy
 VX97EvlKACsneKfCxdvy8BlaYwr9cc8E6INgevBgjn5PEjvHfEFtQvmDBN/PbTFteU5Wnnoi9it
 U3sU/4pkYp4BKe8/rO+zkMWngdUJLKrE7R8GfmHVFtPK1oo4AA60MimyWsjg+Xy/swNLpXMDJYY
 +BpLKke/WjqrPg109iUyw3qCjWiL2UBToXMShjo0FZrEofkC530sDo7riTlGi00J5AU+ZYNAINm
 6wDMW2iVTEVrjaRZkb4CLKefuoK+9UwnO4kyq5islU4NHq6TEsItafRjSRTPkNKM3kPwCvNiuGb
 DmMKgjvV/OeksfUgF8242waam6aFNb3Ue3CExxhV3bYRVXrZ9Q6z8P35HBjOJC36VUXX65IYUmI
 /caMpvbKachHgrqjHqatD54zYJ0spQH40pizLS50CP4CRalalcG3DJ5iHL0QEFU1OZk8Q0gD4OU
 W/930RtZpTHlY2GiOyA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

On 12/3/26 10:03 AM, Wenmeng Liu wrote:
> The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left
> without any client vote while TITAN_TOP is still on, MMNOC attempts a
> power collapse while camnoc may still be active (QACTIVE high). The
> power collapse then gets stuck, and so does the MMNOC BCM, so any later
> bandwidth request through it times out in RPMh:
> 
>   Error sending AMC RPMH requests (-110)
> 
> Declare the interconnect path for TITAN_TOP_GDSC, so that MMNOC is kept
> voted for as long as the GDSC is on.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
