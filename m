Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513928;
	b=fqroOqAdBVHJsXhwcwleC627NJ+B2rkmRSJ2rZ7SJ2JwhzmD0dijM8/0EnHRCJDfJsA+
	 C9NLkKOxR5q9/46T6Q6plwOBpKgedu0+ljUmzZIF6AjIyh/C43qMRcjLNRoqFcaYf1Bv8
	 oE/hFsils9LaUxaZEIWsQIT9kdF3nDYj+wu+T8GShTjpjvsgBrjsQMYFIICvzh3wntvaH
	 KvIuG9klKzBoKqCgPUZI9h0gRo2aZVaEX8yM13tBuJ5Bwzbk6hA7o1SY3cS92a/VbqIou
	 0Ib1gPKi4RkgRQwfKsZKqy4+T2I+6Cl2ZqRrQ05EA4g2lVc/eFuCc40UGrc0DquQbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513928;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VqXHkRPDw/mMznIfr2ZqkrqDZrzwgV3klEMxTwDf2CY=;
	b=Y5hQ1v0XNAbpir76/Fi1Q9N+Ajwlj485C4Uc7ItcjFLqwP+g8y1G1FCmHdHfdwoliaE1
	 QoWu1PZ5nvOeXXijjX5BqvNc6vgWdRrwggV+Xe1XupIo3x2PtDULAPCPgxhcobjRNSvq1
	 OHYmu3nrQa5vdwCGhIsZsY3ArPvLO9bZ3om+nULVXACof02gQI1jhNzmT3U5B5rPa6ve0
	 tNHtgzvKh3fTK2yIwSvWALLHewAE42Ko5hDJY1aOFQiyqwmeuzwAelss2fpc29WBilPBN
	 3MF9NMa4DfOzClatmfE3oeGyvLHs5nRMxHRjU70Si+AjCGa102SDajKq7e1UwBUczEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mMzfQ94J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X7Xp/Z6E";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C204606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C204606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mMzfQ94J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7Xp/Z6E
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQbK03295477
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:25:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=VqXHkRPDw/mMznIfr2ZqkrqD
	ZrzwgV3klEMxTwDf2CY=; b=mMzfQ94JmOdr12pSBTie1qRHCNopQ8X6aEUBo7h9
	sXnaYOCOQ44SvdOMqziHZAgSjtLdZurUP8ujsDDr5WM/osHfkOb5fTUHRWsOQ8yx
	n860MqBN567F/OBPor7ky8GLwuFxCMMa4fblUHs6yPy9yiX52sXPzZ0bPSaU/rww
	C/jROwIFcVCoxgzdLzYZY5Rjt+7TquO4Se/rjACoH/E+/XMo6qrKsGulJHK9asFC
	uWocVOViJzeQoqf/qlZKyLmh4m3NXYcDSGZZ8uN/vcbpXbFK5+wu1VN3nt1Z2sZ3
	JF3c0Im1qNOHGcU388ZY8IGLj1v2Yj6eULwUX9EDpeXOwQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e434e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:25:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2c0e6653so141351485a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797513926; x=1798118726; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VqXHkRPDw/mMznIfr2ZqkrqDZrzwgV3klEMxTwDf2CY=;
        b=X7Xp/Z6E8flvojkVlYZLSe8QQWdX0SysVRWiUYMrhBncHYkM1ds/MMsVsN4lWA4j1u
         gw+Gt/Mj99WnX+cFMxKGMZdvBXpJvKzm/0x1o4X7rqaXcz/OMF7Il2idVviiBLUsl3o3
         RMR4Bn9TLYTK6wAptium6Gcf2jM2cA1Kmy/TclBFUfcnxgX2WJqVdfMJf9VDrXFgqWij
         7qPxIqmjlQeEYV9kUuENdCroVBYD8UX1NBb40hGzMo9fUtsfcDR9vdsjxcD6Icxo2Gxy
         yNy1DRCJGBMTOpVKH+aupg5MpQTgteaOYCpAPMnLSZi+KK5jDGbXxS/OJ7pE/2VIUeNE
         Txag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513926; x=1798118726;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VqXHkRPDw/mMznIfr2ZqkrqDZrzwgV3klEMxTwDf2CY=;
        b=TIVq8D42ZyyditDucWkTEk0h86oDg4IBgVs5L6+GJkZ0fHL9jMlsWym2JThVP4ze4F
         A0cnFUD5TuIl8Jk6q+DOCwLz//y/adYRo9ivROvU2d++YqkRCH3G2aP6KLqXhQ04u/ZO
         3//V3npyIfXXuaoBS2ZdtLf0SxL8IpVbX8CXR4DmNFowPVo5pOFFB2W6SDN4c4mLHxef
         qL03lGNGoL8blCtbNtQoFEiDyXFqZg8n+WQ4cdinq2+p8jkl7UU7V770Eokg+7daPI8h
         WPmyZjgCNO2Rc5g8fbjbyj2TefkdoHygPUAJohz9fryR+A2gmtSgVDQz7cMyVjbZIt9k
         h7iA==
X-Forwarded-Encrypted: i=1; AL+hErE3d+AKAwfzZMuAQqD34zf45Pb+QfJzF4IG3dEo5vlefhB7+222wvrhVfLq0uzc+0x3B5Wf2cN9YsR7CYB2@vger.kernel.org
X-Gm-Message-State: AB4q+uEOl/7LSeQtdjV4xfrptFA09fOAQQxBW6Q/5kbCxZBLWMSp0s4k
	IqUc3w//VmiiORikwgNW8Rtb0hv9awwwoHOf7+5aHUQ2JQ0P9ktTF6vcFMUY3rdnBwIo71h5GS7
	+B6mgCZog3zgxdrykQK1A5Pq/U7+VWkFTVAWUlLDdWqwqUGcBcsigkFmRhcj693kDAXjW
X-Gm-Gg: AZFdTZeQotInQI93jbKhHpJrBo+jvobiugKZUHJsXhCqoNWC7Cjia6nq8MoYMznCxrd
	nhlghs7wXHMJy8r+sLn2BVEf6hEyVlsGa3xw367ulZyzsbmnwd/IVLVCcjl5RUZSM/LphFS6EgP
	SMOHj1JtMqItq/SauQhn15pWhwsH4dDABmPdXrlfO6WipcUywggN1XtoiVAeBTdaVYywH4TVGN7
	BxED3J+TmYwYHgJH6rjb+OrMkCYDCLEnbo6e8EJMUbEEabRt4jWWQ3kGUaty22AVYNySaux6IgF
	pz0yi0wFIFbNZE0MuqhN3CuuUH+YSjOqajltB/2aeCw/VCEZMuUCdojaJgd49daZAKNEd3owaEH
	dKP9XcsTpPiHG6TiFVg50kBVqP8ShSzSWOOvYCPkXILLGb16UDCGSAGzf+atbHy6hwj5v7GcNLy
	yZ
X-Received: by 2002:a05:620a:7109:b0:94a:847f:86a0 with SMTP id af79cd13be357-94f11b00778mr311393385a.17.1797513925600;
        Thu, 17 Dec 2026 05:25:25 -0800 (PST)
X-Received: by 2002:a05:620a:7109:b0:94a:847f:86a0 with SMTP id af79cd13be357-94f11b00778mr311386485a.17.1797513924967;
        Thu, 17 Dec 2026 05:25:24 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm306021145e9.15.2026.12.17.05.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:25:24 -0800 (PST)
Date: Thu, 17 Dec 2026 15:25:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
Message-ID: <cowfjj6fqsbsgn2clpslgjorgask4fmt6rhwmhmlx47ekqgrwv@6adokmpdoakz>
References: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
 <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23e2c6 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=VmbudxjlqgfMiwqeeWUA:9 a=CjuIK1q_8ugA:10
 a=3Q3lADbaBCgA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: eoNntSNIpzidlgMDfwTvmPZn8HQZ3xsv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX1kqIxzmcreyd
 SaYgAEVMQ7XXGIqjZ5uAT+1SK2hPh9D7gX32NGdyQit4yKg7nfoG4UacmOCQy8IOs+ad2Ibp1eL
 uKlAsgwXiW9eFL4+oOsi5FKv8R73NPA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfXzv1Ka95BCKz+
 XT6OJQH1nLzH7YPvpJ0hCSBvCgIl0Xb2vNq18v11V+L6ceO7BZ+DGFRxPONEhwmhGo+hMvofNFh
 FrMhO7Ay6flGFRBm2ZWGBNVIG43gNPMvC1SfowRheplmr1ZG6cl81qw8rVI5wYJO396bAujUdMt
 gfb1qjKJdZVmxmZCruN9FxolcG/OczNsakgCOXnhAlRezDB/WkCW59FCytCXzfpkF7qPA0L7Axj
 Ji7qsNpvVNbZeu8y1c8Rhb8TfEY7xQ6HoF7HKiHuKbWUABn2jGb6bDevz77IfZ101Te0QPRlmRo
 3dXmjfdLMmXwfQFKuvuLx5qgRqYQjVLzG8vUSTBcvnjtLrzDAZFILZIOZe0r2zNb1gNHgWvul/3
 piJgZPLURIzRgCB2B46apVH9sn6eorAvN1+KvQk4jQ+5WpmzKHPNSvU4DPBTc4JDE1D+Jq/VDQB
 h63h69tao3Tk9YW7ebQ==
X-Proofpoint-ORIG-GUID: eoNntSNIpzidlgMDfwTvmPZn8HQZ3xsv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170053

On 26-12-17 10:37:47, Neil Armstrong wrote:
> Add the 3 MAX34417 Power Accumulator used to monitor the major
> power lanes of the Deckard headset.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
