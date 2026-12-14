Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251936;
	b=HgWOxaoV8bX1jVrSyFYQTsSSy1YiqzFs2y0zq7l9uh8uIo60f54TdrOdJCneh0YBcTBD
	 QaIoUwv9BEyVPRYrx/f88T+2c8AY9BaGwAY7S5i2+W1YAQwXwot4fJBf+2AL5r3mT4V6f
	 VG3ohDZBKtJQtLoKzAR4MXtUa6AAiV35+ThI8kQ9FbAuk2MyIl4RexS5jblqtrHbCzVsU
	 dl7ZaOS6E3W2pTLsRFZOL3V/3QecImDKH11H+u7kxCzYPicnYfCINP/Z+/v4ZtWgq6FrO
	 dIginR9akoh2Bw/LPiQuJES8X5KXomn4Fx02pn2P4suM/OUMXK9a+GSlP6eXZzNFV3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t8wGIgaWKV6Jt215fX2s0ksA5EnspYRl1CPCpJIu4dQ=;
	b=AFvZc9UJsn9fvN5KiKUmds0pb1Rxb2jsRqO6WNuFfwpcgW5rv0dW5fdIq+r/B/5nVfxw
	 5dtkhaFoAxiWBk1raKpinYTzsdTqQ9EhneJHa6hBOHrcnMD3KZCEJXLGj1rjqks9Swcm7
	 8asz+t0qcHxrpIuWqwrX3hrVVhQQ5+4m9W2r4T22ZyXXbRcCmvH1AfBdU6/tkiz9hBpPy
	 EbgXhX3rj2tBLaNp8rQZ4yaJXA7+L7c6npFdAVdfiqce3X/71TVlWvGOTOcgWFeo5xrqb
	 p5XBkd91xLG5buGo80lHZHjd1bSgZhgW/+TFHAFCyEv1uTKGpa/UN6PppLTrgRCDslw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xo+IXyv1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buStbcT7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4450606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4450606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xo+IXyv1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buStbcT7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHYbJ1588084
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:38:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=t8wGIgaWKV6Jt215fX2s0ksA
	5EnspYRl1CPCpJIu4dQ=; b=Xo+IXyv1CX4gWjrRjtXiPWn8mYbAnxVJxss7AwNV
	eaEOkfBhv1J1l827Jgee3Upl6zl6iPpJ7gSQXid76UUofBLpZDwUYH4eftB4bErL
	CdB4IL/FC9Fnb9rQlXSuGdh3ZmivowpAc+UQJkW0fzmNlx6H9XnuWHcTQ6u3GV3A
	O6omoOSq6TnC1Vk47ukPRpQ3pzMvjbc+wuBvJQ2pitjGOyl1euSErVmOUnZedhEU
	bRk1HSsZ/C85QAVsaZlx3ywSskssDp7FxQJMhVe4sONOgDpEPT5iinLNkqXjayYt
	qzjSnazu5cb2XQyVVodm212+yjxAkBhntRvtmfZJmQqyhw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988j2m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:38:55 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602505b32aso6551221cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251934; x=1797856734; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t8wGIgaWKV6Jt215fX2s0ksA5EnspYRl1CPCpJIu4dQ=;
        b=buStbcT7zb1DgeMQ/yu7RYemzXnpdnJSlAH5svU2w7kYgG0qRggAECCzjP+JgRSw/M
         3LmVNU3u2/e7F6HNEORJawQOtHTQhTEuQH8JokDBcm0lodPrabGXPCiPiZMAvqfhWK0K
         wFcQS2RWWb2SqX7kP93y4EBlmhgHkJqauDj39FlAYAEDrw8fOUW9AarZBL70+OWJ/fTZ
         vc+dMUxJVQdcAwf5EPeqYcN7qpByh1roEFiFofCPvFvu7u9kFVRGaDvmFkTKafWPp1Sa
         n6l/Pn9DdagzLLcAWVScKOWhxwthEdkX/RH+r22+mAOK/SZTyVBqTjoZtGTauB7HR6H+
         9yOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251934; x=1797856734;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t8wGIgaWKV6Jt215fX2s0ksA5EnspYRl1CPCpJIu4dQ=;
        b=TSSuaXKqVkWCrbr3UYCBHljZH2Lv2REUtKwjey6sSKmFUIDU93lBYKMTyDOGuwj/ie
         gsXPCUz+vrdGwSFyaLCGE1v9sXsqOwoU2KZaTHXy/MrNMVIuUHu81R0ZTDGK9wX0nH4q
         zgvTO1GoHkUyWrtcyp1N3VnnJL4gcyVhVO0yiwVGLftNtV4jYctOQ82WZ7Yyf2aVEVL8
         d5N2bLjpiF1VBmbOSrunRb4fZ3nfYLci2Fm3pWDKeVuB+7okHre7HqDQv7J621g5082C
         YwTJqgD/iRg/godGiDNNbwEyX2nMKjjLC8PBnUndr5XQ2qlnTDlHbZmM90dzxddDb5dY
         tJIA==
X-Forwarded-Encrypted: i=1; AL+hErGaud41vByDwq20ckOfFQdGMfDznsovxDEM3PQH6lBk37Og7ZFZZ6mrQxOiZ86ELZ7vgzSkfYHLQZtiGhOj@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pzbdx3iH93tCaeUql/Qh56/PmABvqImfopZ30MqhOfouy1LrA
	Hljzy2bTzRREGk5Qd1sDzVuAJ8oc27rOwFXKjb6C8dQPWRbrckthoyKWA+KadqxLu0lkUiiTsNO
	EstOXz6xzptmscdUGzcTbqm78D3Fbaf2oDsgkC42Ujx5kOUOkoQ+l1lchSst7eu9gL/rh
X-Gm-Gg: AZFdTZcvjUbp07C9jb71NfMoWNnjwEfxUBA6aveHKhSRo6zqhH3TKzm/xTDyvM6qaC+
	i6ncPTKxMfF2vEM3VnzklSIiSUFxMi5w3kVU0stPpkfVsLm8VtfYXSGoauQ9MSQGH0z1HyVHxSY
	SABEtQcDiIFFKv1xySX2KZUfI2Ef5oH4aMisWSt8m8+pT5Cy2UO96Q/72nVeBVJszxkFb5IQV9s
	ra9+ESfEOQ5ympwk0V6/7Ng5415z3cJHVHiF+k0jyog/3BPDbd5uue9e7ffjf0dKtc0iRXnnQiK
	GWZpkcNIREdbg57Jm7njGnK7NF1mht+ZF7J/nmPKZUskZz6W5CUgFVm8aXXfOuGSD/ux0aQjjZT
	oFTQUpvBKbLj8q79ZjDr+2DMIAHDwbZCxz2EZ9R4qhvpCVTcHSQlz8vQelUdBvPyVs7AYWiJa
X-Received: by 2002:a05:622a:ea0e:20b0:560:2b9f:4b14 with SMTP id d75a77b69052e-5602b9f57acmr1595821cf.19.1797251934063;
        Mon, 14 Dec 2026 04:38:54 -0800 (PST)
X-Received: by 2002:a05:622a:ea0e:20b0:560:2b9f:4b14 with SMTP id d75a77b69052e-5602b9f57acmr1595531cf.19.1797251933381;
        Mon, 14 Dec 2026 04:38:53 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601819f68sm169760066b.82.2026.12.14.04.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:38:52 -0800 (PST)
Date: Mon, 14 Dec 2026 14:38:50 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 14/14] arm64: dts: qcom: monaco: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <ol4sg5w5fymtcpmajvmk4f3uac6xuvgiozsgp3hl6pzvq3k6lu@twm2eoysqlf5>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fe35f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=UnmyoNk_uxlNfbwS11sA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: qNahUVrIUvfCgubyW-oqilVmmbnh3OA_
X-Proofpoint-ORIG-GUID: qNahUVrIUvfCgubyW-oqilVmmbnh3OA_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX2Wh25e6dIfDV
 ZaVekvtThZdQ7T0XSZ2Q7lwVc2p/qQBmXc33ptDkSglMhw9lnBwIYFE1zxMonR+IS9/P8H0OCUm
 egOTT7Vr/3+zZlo+CSvne8dafNZo+gVwa9X2DBEdjDGvJShKhBTT9JT/Iw/qUTO//Xm1uV7mUyU
 Ji+ehhZdDW4KOQXJFNFqkUHn4TDnpjV/MrK56STAgfGrgk+T5NLFAZk9mrKjCGDhdv7Mg8xpqm5
 1DEDFqZyyN6tFe0Q1XWUwdTghSWN9gwpW66/ts0SHRoRuPnnJj1T31P9FnvxUHa92g96vyyj1Tc
 C3AbsBqYTv+ghfqeC+jDfVRSJAjL1CZPayoBUGqni719SiXVSC5PWOr2D/jxudJHEktD4c8Lt7g
 1IuQBGy/uog0lw9e1nYbGcRF/Z89hIA+QQac03G6lsRHmXuUWehvbP+i5k904zWRx2A3tmQ1idf
 +jcsNwIQ6KbgWR1cxhg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX4iMvx/9b+pNp
 RADnvGzfMMb4FXL0v4ZvnYkg5+xTtiUSv8MauaaIjbaGfH1X2fWtdwPHGM0G0KEJvjdkOoTDIBk
 tQSutIiotsfxkRxQXHIcoZWFwoUlIfo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:41, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the CDSP fastrpc node
> names context banks 0xb and 0xc compute-cb@11 and compute-cb@12, which
> doesn't match their reg values.
> 
> Use hex unit addresses for these nodes. The reg values are unchanged,
> so there is no functional change.
> 
> Fixes: af0d19ea5a31 ("arm64: dts: monaco: extend fastrpc compute cb")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
