Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515220;
	b=5btPsE3eW4ciE/KpTTNjB3dJCQJz4l3DFw5KQ8frzSaU9yaweKF6l6jGQIXvVPgzC+uk
	 EhuPTBvAvJPk0lavErRQ4ktaMZgKHumhLfmDLE+SnfgQ13nn5CuK4oLF6tK3lkbJjvq91
	 uzpk49SGrIY074sk7tuqD1hiSJVw2L+xfyHErfGGvyQitc1m+gCfEW3WnkbOUUHqNU0Px
	 7EciRbtQM7moawTD+S8gLdUVy+PDvwmNk4XpXunGx7zLE+YObfcIkJci6iMaOsJviqZ1H
	 vxJeATbkrMeG+leL0TaR9+iAb6btdZk2G/jGridHL3q7zF/gx49xKxq8TTASCiS7eIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515220;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IR2LhO4BbSL3GcMIxE97E9F4Id0v3a8nvZTUheNf9cA=;
	b=PuB+dq4gV79tEjknMvUP2zk92ipD65j6qKMivInm+juqG0z6r1Vzqz6JDzpB6/EsbnBR
	 3xKUpIi8FaVT5VTEjaZCRQI7BOE/l7xAfDOo0eVql+7LhjY72vuTiSWTpA51+iUmfi0xm
	 doKJYXbar+S9sVI1wbZZaZk0MmxrpwsFuMXOPsLiw4grm6h6j+Whg92uWnqfaa2Lvr7W7
	 GWLh0IDBk69tYbzaFLdqZ+46fNFyMI7jDlajqTXYb1yUqaRpcGRFlC2MMlP9s4zDoeg/W
	 Jguu8GKTngxit60sK+7vlKXgT13qbQTfFi5fTK2QQdP4GriV8oZCZBAdHvbJDPoDsVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anHufddX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eldwnJkU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CD7606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CD7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anHufddX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eldwnJkU
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQuui3289998
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:46:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IR2LhO4BbSL3GcMIxE97E9F4
	Id0v3a8nvZTUheNf9cA=; b=anHufddXwe55o3SgVOCnS8/lbX6ITBcXW1IXTdlN
	7HxZBMXKQgnncc4RsQMk5ssQ6qbvHSIfzsVddygaD4uOFYprNTL4DiebLY+oyiDZ
	rFd4diUKPR7C4p7zVS/SPvPZYE7T7jhd84/yWbJbGsO3GaAy4Q4qZrCQjWAnqW9f
	8bjcKgyhEfFnb/Oth7Y5CDNySlEnS7erQOQul3zXr79GBshKJn+n8Wntda86zlwy
	NxpkB3F3wsBsRrY6qQ2H/csj3nqN30htynOzsJqdx7O8BTf+uIVo5bjBJRa2qJfS
	QJ1dqhfx+HJu+6KKx1AIERcMyxBoajAfrkVuHO2z/+SluQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhf07-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:46:58 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f040f23d0dso241654e0c.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515217; x=1798120017; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IR2LhO4BbSL3GcMIxE97E9F4Id0v3a8nvZTUheNf9cA=;
        b=eldwnJkUEi/ABy+acPvyWt7aGzcdyiDHHGwUD7sNX54E1gZfhlFGCE8U9B8Tq9I38K
         xSrjJXLd7PCTq7OD7P2wmwHSDJzrnVSvMcFB3boDjxNICx2mnSC9rP0pC+mLmvn39yj8
         kYk/awEulWhJJw7t7PuZ75puWp/NVh4ASwPQvdoAHUiXIMxD364PkgQsSXNjjHmRONXH
         floddYZMv6hNIJDaDA9nFp8O2bk8L6Ogo7pQ4u19gGOGMgrcd16iHtZhrYg4SMzHZsjZ
         aXCW2lCe97mXxF+DKbmRedVaz4CHpeaOAwbGAXcVFbULrbkMknRF6rochc2jrHAVjcGR
         4R6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515217; x=1798120017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IR2LhO4BbSL3GcMIxE97E9F4Id0v3a8nvZTUheNf9cA=;
        b=NY93nTt2yn8F/KW/Gd8Pq+DvA67uBRUCwjGfenNPuZmdP4zZ0xcrGJiXHsojHFBaHN
         5P3y7FbMNlKhiOIExqctIoBkbvnhD+sCVEnFzSpo1z9/SAXsaAXe6yJFcUiOqqKR6iOP
         2fhK3GBBUUG3y02urX9roVwYnqB1Ksbs+PkItC7MDt4fZ77ONIFlimnY8i32rOEYHPmO
         95ygEeciawHLmMSmrO4ujlJgGun+LXchBNT6Gjv2fpFcyfYgA9+Y/bfXtLMlvQ88lkah
         /dRUM2x/UKCfN4+P3LlL/eqfbcAYo7GvAcs7/wo1mA1Eovc9lvU3fLSILhcoOk6qSDcJ
         1tsg==
X-Forwarded-Encrypted: i=1; AL+hErFxBQnkgwcEPAgJFV5RLgxwdiUVxO1Q6zDjl5SfuXEFCtj3h2OV3MW3oKo9MvmzXA1B4HLU7WuzkqwmKVhd@vger.kernel.org
X-Gm-Message-State: AB4q+uHp0Nsit4OzatT5K43nPjK61vs//EkG1a7attx67x2D8+skjfBB
	vGiLHoGz3KTpfzKG5KMVbATNRGgmJ9Ytu43u63UKjZVgWC+C0lczwyTySS5YeXZbZgTOv3hV56D
	pgF+6k8R+pibaWWUiE5RBmmCMKy7HYIBOjHVpx3mwyVOQZF2X01e1lYV3kMZIpYqbQB5w
X-Gm-Gg: AZFdTZchdTMfhtQSFDnv1sBheK2RuVkqs9S9QAR1CUw1rYAP07ug6QHvHI/tHiYECEE
	gpibd6n+MnMgfHz1aK+Zva4bmx+UePYTExnVBxsAT4NF+Sd5Zh65eqZCSgjkqjtQyvtb6Dr5Qor
	O8fM45WG++HjLrEsJ5FAnyENGE+RRJXsV20URAK2eyrvihOvfosjJ/b8EMTetGAyz50iKujJrAn
	BRDp/mtt8mrWuiTAuP56Z3d45ajWZlr7BHIkW7Fx5smEYM+gAIoFzKcgit4Gs07Tcn3CrZKA9Vb
	VeisUYAY3ciZ/BW2qa/bTsJUTh8m85fBVzihXncvT9ES3uHBFdMWFhn5rkR+MgqVBFe0PnPjo89
	vKJL33N85yD3EaXslW4tfZzT5iKLf1+bAyNAvP8me9HgWIOr8iFYC45eSXpFWLyA74qrMwyAgBb
	m+
X-Received: by 2002:a05:6122:885:b0:5f1:a8e8:8d37 with SMTP id 71dfb90a1353d-5f1bfb6b13fmr508596e0c.14.1797515217218;
        Thu, 17 Dec 2026 05:46:57 -0800 (PST)
X-Received: by 2002:a05:6122:885:b0:5f1:a8e8:8d37 with SMTP id 71dfb90a1353d-5f1bfb6b13fmr508529e0c.14.1797515216588;
        Thu, 17 Dec 2026 05:46:56 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm13067555f8f.22.2026.12.17.05.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:46:55 -0800 (PST)
Date: Thu, 17 Dec 2026 15:46:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 08/12] clk: qcom: gxclkctl-kaanapali: Add support for Seca
Message-ID: <kw67up76m4ue2co3254wotfo5vwfq7qsod77zojhfdlnebukv3@klpqmjbpfprj>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23e7d2 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=d0-ro9qWe17rWg8CTgsA:9 a=CjuIK1q_8ugA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXxxx0us3qd4PE
 /k1COw95/g9jrHHsX33uIZcKQvGnlTGe9cKnYvigcpU/eBG/f3YOqjjw2a4JhCRzABgzFrMISq2
 ZOrVJwBL8wzHZAqoCG27rJndxMqILlI=
X-Proofpoint-ORIG-GUID: FGFMeeqnZQWDq9Opv7r8t8_iTKwmmB_K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX2U8HvuNepSoM
 6O1lUwMueyXRQRsHk3PBKCX82vkZ869rubqZhssnujZSAqNMj/Lq2+9laiFE5X/PAwGHeHnI7IV
 H5P6/yX+vsoZySmIfzNIj4tdb8aANO5Fmiyh3FUoJ+X8LaUSUjQoYhueCC0qzTlOx9tCxQN8F0t
 KXL5UthOitpNwCyHI3BlXn2u2QHihzHJ0VCrFfJFfqy37j1Gt6qT07v8lu2lSjD+S/qZDoxqDNd
 tB0/G5MqdakUmD1BJX4gi7EqaBJvoAs9qenKiQn4Yq//wJS/12H/JArEOddAeeDW6u/dHl4EbcD
 CWgNMqbklbGAM83TLciAx+ck6vevjuWvsFI48JWyI8SP1DfIjPKCdnPv0kgHorUXPzpcTU0Lyu5
 j7v9TW/yM+Sy8Ze70DqNaUumyoUvQnnQ4ABF5i3sK4emgMmG1W1QK6kTJflGVJfEL28w9fL9YjV
 +FQzkSYL46pJpq8ag8w==
X-Proofpoint-GUID: FGFMeeqnZQWDq9Opv7r8t8_iTKwmmB_K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 09:26:10, Taniya Das wrote:
> The graphics GX power domain controller on the Qualcomm Seca SoC is
> register compatible with the Kaanapali GX power domain controller and
> exposes only the GX GDSC, with no SoC-specific differences. Add the
> Seca compatible to the match table so the shared driver binds to it.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
