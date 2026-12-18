Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582892;
	b=Ac1S2SdS94lcRAEOHR/ctCV2hQ4QjYSMq9c6Ov09/pk2hgrl50aRyMnMn20dVeTbxPE0
	 V8hwxmL5nLL8OkTkARLnjIVVyj7Jm9cmrVh84oBHI7QjnN3wSl5gSxBSmlkPOwmFKjSTm
	 eH+IuFuBXrQpxKEh92ZPqnuIa43Be/EI0DBaLmbv/2v9mYRd4pdDAaOZcnk/xnDTqPDWH
	 DsW455ZabTtjcnLwLDNSpj0bkBhcbCuS+O85M7VEZGlxk7vinAFxWdiehnZWwaEy/1/dL
	 UsFPySsNq0j8Z4zOrNjZqKeE7OUCFU7xV1bybsrUcMX+sv5T+JmqFHuNxtxEaZbttjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cxtaQ4+UhOXP3HfeRAzLwYKOqvNCMPZ5wPinK28UhqU=;
	b=r7Ec38gM6EupNq0uWFK7YT/NxGOGM5NCUkx0GU7yVV7Eek/x6UfUgsFKeFpxr7C1W9JJ
	 VsPtCKn+dz2yTSaQi80UvlR77EkR+/SfYPEOp66yL+6iUMxxUfDjzE6AasjOnz9mI/jH9
	 r0GYEOj0OFdeFBCQyfvF3NWKZladeBaaUPS+Z7fgUV0RBaWOY8eNLV+MgVJuEbDi8X1jc
	 x+Ta15GpTjQxh8cb05fLP6H3wY+duJvRuvtjuQRT5ZqzfU6KGrSbTodhFTrZjMRhbtoLk
	 vNucGWuuwceRi5EegaDCGaefMTKdg6VWFac6s9y/KhfYHCKZ/gAzOUfa6/gmc1PNLLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KStEU5l5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dKm/Z9qf";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087DE606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087DE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KStEU5l5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dKm/Z9qf
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QB0R923630
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cxtaQ4+UhOXP3HfeRAzLwYKO
	qvNCMPZ5wPinK28UhqU=; b=KStEU5l5jEN12RyoannMgmL8H6NjCzalyEjXKmuG
	B+jlveJ9uG0kFV8WBhp7PGOVv96xwrhfcWWXLLWbv0KD/LYNwpnG3csQLujRgF+8
	1jIBSkqvRZuqpOsTkM8abFHGgDv+QMyLZmiw3wdkhdniSAZJyv6KYDVYXcLVHq96
	dkqPsmNtyhQ48BgbBQL7N/pUqFi45WLwXmexWKUExqw0W27f2nYoppe0qgjyM5fU
	NNQejMAy1leXzON9NxW9OBJOrdqZJ/nTXyZF9MuF1M8sFXH8qmkm3x8nrKPTYiIv
	E6g7rks8/TtioBEUZvNIEeCRSDxOTjI27DYl3zCjUP27yg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5htpjh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:34:51 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c92342b0dso249191585a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582890; x=1798187690; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cxtaQ4+UhOXP3HfeRAzLwYKOqvNCMPZ5wPinK28UhqU=;
        b=dKm/Z9qfIg6ZIZ/SleqO4NOJpIozMaJtgOiFKDhq30pManLfbZBlu0vpY5OdUIc4y7
         R6erpKn9vomqiWcV0vBEmx6eulcHOmsDtBSfauMF+x3p9aBvAigDfqfP+4dI54srIxVz
         0SMugRaxhTFdDBjgxyHrzwZ1YWuR6UheaKFHCPvQXKwkSSmreMfECIlsdN+aU+OlRIro
         0f2nHBH/8S49i5fCH/kVvY6/QmVp8uyIoyUKu/ZijRX8qFlQY2YPA/hk9nmv3xnlZYNy
         +Iof6vQgP0DO5Fh+CfM71WP+Uklu/+qL8krZPQDitTJktom+cO2avJBj++WRf9O6eZcr
         jpOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582890; x=1798187690;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cxtaQ4+UhOXP3HfeRAzLwYKOqvNCMPZ5wPinK28UhqU=;
        b=EOHn/5hbQucdlBfWFTBhxlV4ARQWRpOAhAR2d9usNhmdB9N4/Pz3lfl3Vvautkg+qA
         e6JwO2w0fX44IBuKOOf4YNKlbAiKXBWe9CwEGnTDR1rnKZerui941XogS8ruQsFzh9QA
         JwZz+36TkCLStUOf/pXMrgZnD5YQwXrFPu9mJKCKzDsu/jutTrSJQ+fz1hU8nd+85T3F
         ax/T2Gwcvugk7nhhsF1LVpgyF8JCTHzOgcUaE/ncn4Otkb5nLwjt6bnI8LtoPmF9B6Zc
         9/aws06shvz+7ae67EyNWedTNf0MxEPtnb/Lziv61yEbZbuObPUPXOk4lsIc9QoGX/vr
         ayqg==
X-Forwarded-Encrypted: i=1; AL+hErFb0g6w7NsRXbdS6hvx6KZjNy2h4kFPmUxF6iiA7SPKYhbF3qR06N9x5UNTPb+U2AAwQSvR+YrOsK5bi9wq@vger.kernel.org
X-Gm-Message-State: AB4q+uGCz7vv48eU0uPqU3e2hpI5Gkg+7/tdSD9uWURTpo13wQ5reLFQ
	bZlpqGlIVbqschACxc1fuJes8c++2TUTDMEAWWhqPuy+u6apN6nMlG2+B1R74oH5NSlEaRVLRww
	nrHI0p46NXgfDYuT7mIjs4f7WxEVe2YcmSEYYwie4axrN48/3viTdRJLbi/h1qpnfkyx6
X-Gm-Gg: AZFdTZdU2VoVH9RBEbqI+hI6sttKjtC9CnGo42/f5DLW8hahdVw7ZejXyGsbK5CVx3W
	4igvnFhTzrerziPjWxlNAaPj47C26CW/bNIKvQna0UtiJP0C0COFzQ6M1ux4CWtOu/hFacIDyzg
	QfYFjkG0qhqrqnFxbVLnS3p85AA6V9RZrRA0uBUb1f9BhQklvwgFmpBOfTPERf/8Lz4FcUqNi5B
	USRyxE0KKoeWFRyNBhetTBOMo3SSDZjM9+cWCRC7xaVjxLICGLIN8BxsZBElxqiyqAlt8o1UkwY
	RfxY44ZTyFP+bVtD5oHbzLuSyTRBuFkeVGpVEE4du/z7F+27qFnN8RPxHYnSaPSLKju1WbTKb47
	qlBGfB5QVj309/E8WnVIjigox66Bl8H8dhn8PwmPldODgURSPx6AOQTAipJGZ/CZSkGM7+/ycct
	A=
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr911902085a.29.1797582890334;
        Fri, 18 Dec 2026 00:34:50 -0800 (PST)
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr911898185a.29.1797582889712;
        Fri, 18 Dec 2026 00:34:49 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm25924695e9.3.2026.12.18.00.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:34:49 -0800 (PST)
Date: Fri, 18 Dec 2026 10:34:47 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org
Subject: Re: [PATCH v2 3/5] clk: qcom: gcc-nord: add support for the Seca GCC
Message-ID: <7nl2naerwyg7spw7dldslq2wxzklupg7x64swinz2mu3mhu7m7@dfmuxxosj5bo>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
 <20261217-seca-gcc-segcc-v2-3-09f0e80870ed@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca-gcc-segcc-v2-3-09f0e80870ed@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24f02b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Wk1nfZ5mIQiLytPbbT0A:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: m6av1Fo5INAvd9PgOwuIu4KdLUmn9nJh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX0h+LayWnB8ZG
 /AfdBABTvDJ9oBSlFhntNfb622ZVSTExcAnczkrNWTHWdPUC0W52Kaa5xWUlbN33X2HAIFUmmzx
 8UBy4rH1OcDAk6GteQf+q/Ml2UVJbbaXPzE7C9JVENFYk0eqVJnYgO3BsKHsJlfYgkaWNFDnevv
 bImbG1aBl0MiFAtaYLAh4xo/gYgj+IPTaG5qDZBF35exxMWvjxgJ2LJBkCzOHfSA2s84M3BFeTF
 wQDS1UCfULcFUph5GoLz0b2rrXJfWCPwIfxuUiQdu3SpmPANOrmM4DvwzH/HlXMRMkBfkw5tQiF
 X86r+smAPxGHtSjFiGb7Wpr9hp6fDDO2MdpttH5fwyR31w+Gc2UGYigItW8DRpuqa0OAn5H3f9V
 o4S1crwgm0uprRkDAfm2avbgF/MfnzbA8o20rd2qJ8j10ulWSUt1RQSBv62A3VHWLld3ii4OTeD
 e49L/wNFqE0DK9a9b/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX84ncL7TFemUm
 jzXo2B9cpgjX9etwp5EcQarvF9louJRkWqIuTxu5iTlLwcebE6Cw0WGBxOAVh5QZf3T73k3QDzz
 UurnNBApHqwveE0Fpr0BQWe27B6LWrQ=
X-Proofpoint-GUID: m6av1Fo5INAvd9PgOwuIu4KdLUmn9nJh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 26-12-17 16:52:43, Bartosz Golaszewski wrote:
> The main GCC on the Qualcomm Seca SoC is compatible with the Nord one,
> except that the QUPv3 wrapper 3 is not part of it (it lives in the NW GCC
> on Seca) and that the PCIe link AHB and XO branches are at different
> offsets.
> 
> Add a Seca descriptor which drops the QUPv3 wrapper 3 clocks and reset,
> and uses the right offsets for the critical PCIe link clocks.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
