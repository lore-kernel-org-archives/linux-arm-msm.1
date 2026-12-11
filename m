Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994061;
	b=FEfeAma0KVfSOIl4TC3BTqO02OrCFQYqeiz3POxmrAZ+OhUsY2+ZdwBzuyIxSNrUOmf9
	 DC3wMA7dC8tNgkvHSM0zOQgTrDJ4rgRvIE6DMStBKmub/3sgLPnTcklobtSkgHgoAuBRB
	 OQVQRYTHvM8k74K3upWxfRIJDn35MXyf3s2qmJ6DPksoJSGl37yGfoR1u/7tcK9g0Q491
	 r6sLS27nMaVHMOWnqB6xrgFSsixsgkMmhjkBbgxPqRd5BxsvAat3XybRvvwKoex5jzluP
	 A0yFQdJoNtYIjwCGj3uk+41hYdkZ8iqrFxKTt8aGET36JGUt7QW8rMhm5/D6zQziGdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
	b=tRILaQTTh5dvb3tcvSPsYYux6feizlg6AeGY9WkTBGkkGcqHdU1lSrdfN5fRkepvlXSo
	 q5B7pbYQ8J5wwpkZf0U1K3vkfSrymF5cwzPnx3l53KIdu3npKtoglUPcOlKETLktaD4bV
	 5R7q6EjwH4NcOoiI3Lc0hvXUVNEgKOUxz8JCAsRtDokuEQKmSB9T8zS+mtlTnHaHyxXYE
	 CqPx9gifRIglTMhB4bo7Yg/XqRMmHDjwU1qkhIY1dlz9YR6rlo5wuM6RBG/Z2Im7UQRW6
	 U5b6AZWePaGU4y3uIEdTv6pJPqTy25r8Wpg6EVApoEv0fuZg/W9XGLIkoZDipyzLYEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vx0ouXpN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Pu3/ahT2";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21CB606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21CB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vx0ouXpN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pu3/ahT2
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pqPY904772
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=7GIy998lxn1YwEZjlOV2KG1i
	U/g6cgfbZdwJso6sJZ0=; b=Vx0ouXpNa01l4Pi01+P/LiqgE3JHKrZC0Dcf3XC7
	zAs6X1cwgHZu+7PGJo2IqspikpXQtaAwC9ZYJWAA4VZlEhIhk0DvOgp5rONT0MPO
	wq0h8vI+7VvUbwlZdB/bvQt2ga+fKfEqjUbcE9oxUxS3zzp38FbyeJBV/i/26IKo
	cluU3RmebG8YXIdMXjbfuMUSCLxhf7LtBBX9HOgO7YdiVSzt3tlE4lrWtTq/4tDG
	yMC+jGN/eqa6sMNcgq1nbAOglV77oOd+/1P+4h0FnN7noY7Mgf6Hynm/ROZs+Z1a
	vY5M+M+xHCccckPogR9ssTzabdVRiez7nSrw15jpLH9MPg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpaff9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:00:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e6eed6e76so24705311cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994054; x=1797598854; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
        b=Pu3/ahT2a83ny/Y7W86e68bNNEwvmW7/GqnvV9jDriyVgycmr16n2AlBEcnAotHtxE
         rjQvfyz6+e5Fhp+ocnw/llc1KqknWdTbx9HzjYWr1utWJCsWo309VC67RPB2EnzLNdKy
         Hvmw6pNMhB+tBfudsuNKNEyfdbLDEVZfM0M0nFm5FQNJgwJ5zJpMLXC8DrbKtgtPMYSI
         IfLt1ZFGGmwJ6srQ5mDfc7wJPGru0wp/bjZY8US3F2j0y6kLulIx1rtDzNLu0JYaS1g1
         vGIfa3o+bMEuYrqsU3+j/50EisIkNhwrPj4kvHKSiBrXzxqW6QhmPZuE3jszVOe7lOeK
         YzcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994054; x=1797598854;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
        b=KjWSDh7q2r0WBMq/I7IhpbKvjo8Ofc34LCgTomLuusCJvm2Nje3Xb/NojmyZud9iqR
         aOc91iPfGswmNso05HrENT808BkGYngj1b8nxAL1qgz+0sLv+M4FkLz5PzmFKY/Y5gYb
         74rCswWysU6LlbghuEMEGfqIVMLugOitlzU8kOMGaiUdFkPouzVSqFkDmwjpSP8W1FMg
         6MXrnoLqvdilopc4uv5CUurE7qUZ/WWr6AR63p/NGWFv8GT34NHjmYVnXsKE9lRCjNJz
         T5CD9J6p3q85O4v78Yl+SdJ4tUorvSZ1DylU0tTnf+01nIVasSFwZ4L0OpiftumoMwFQ
         v5VA==
X-Forwarded-Encrypted: i=1; AL+hErEcd9LJFE4URyQRffeiPtBaEELqBhi5y7KvyBukRB3k2h1/YUwH4fZ4unGz2kb/ziltmtsgq3szPf0yaD/r@vger.kernel.org
X-Gm-Message-State: APuU4Z9DB4AZEbWonNAbt2bzLkKABwOxX3fm9JiOGGlUclYfYn2qYNmS
	iq3GHFTVSJFIuJBdvIblj+cWimgqsZI2RTyQMa/fdqmpGwd7l+HAUp63SPkN2SSnetyfi1LZMd7
	hFdoWjthP9kaP2wXXy431PXaQelacQ+UeeluHyRwpyG680OqijaqXK64MKIPhe/xeJhxV
X-Gm-Gg: AZFdTZek/XnB4qug96wTCtUj6JViUSVwo5I3pOyvRxsiPaVvp/EtGO/caTJWPxBtfRY
	O4j8rUFnpu7wtVwHkFtdL0hqGmuZkM+5sW/0Vb8Pccq+XG+m11f1dZc+xTHP0FlVJ3KNW6NfYGk
	wGLh+W4KrRcBE7SJDXtx7IIj43ECz2k31Fsz1rNw28H3ZBxeL3LXUP17m0U+Ai9lvj0Q+xQtzr8
	vE/6hcfhsbimkTHw+JiINM28pbiCqaeuv563CWrj507DURzNa9SPW7wPP6wZr7DiTRjvp0PWF+J
	k38DoXFmvEGyKU117t6gEJyY35MGPM/E5VsIWZyTRhwpWoEyueJI6MHJQzK/E4Db3XZJjQSxT+8
	ih/p1BX/9D9EvlFjdgxSecZBX18J7rdtpb5n6G7Gd7YPoPIehWDZvF4Hvus8VM7v0WAyZs8yoFg
	==
X-Received: by 2002:ac8:5d02:0:b0:55d:33e2:a351 with SMTP id d75a77b69052e-55e990a641dmr50167841cf.15.1796994053109;
        Fri, 11 Dec 2026 05:00:53 -0800 (PST)
X-Received: by 2002:ac8:5d02:0:b0:55d:33e2:a351 with SMTP id d75a77b69052e-55e990a641dmr50166161cf.15.1796994051929;
        Fri, 11 Dec 2026 05:00:51 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm51702805e9.15.2026.12.11.05.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:50 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:48 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 4/9] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <6ruqossyt2klynswkai7k6abfx32pwnw35sxud455ltmtpar3l@abr3vzrycpxt>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXz48pgJHHoSD1
 kUxC+wOb9lcDLU/WVtNN3P5ERye15Yt40EqoIBqKTPww5pRUQ0JGRW5BksjBQ+G54wohNvZ86vr
 mODNTL2H1MSYMxuj0Hb3uViox+LJiZ8=
X-Proofpoint-GUID: W4tPSC_zje_Gf3RNCPocLiuvjEefyN0X
X-Proofpoint-ORIG-GUID: W4tPSC_zje_Gf3RNCPocLiuvjEefyN0X
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bf406 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX++88/2IEO04S
 /hzOtjy9EGc1vA5COmZLS0OwIqlu5ojqbGFpKRT4AKN/Z0N4kAuP3189ZYpoD1BXimsSdoDJ2LR
 KdxN5fr/cFNIIYnl0b6gpjT0zzv4qpBN6hpcMsRYPmkUwL7MEe4y1/0knBrQG4ly243VzQnUfDk
 68+VBy3L0qBYGYv0OtPmDL+BM8VcZ2MJm4pZsgLcgPdHUCPGJPmrY4SFGIfVyitFBLWogMh7gHW
 w10r3oSG/b2hzugMcy5Qw59sT8tdNlauYm3o8R5mVU12/9qHNhVweOWtqSUqOQ7yWzElKAcEIG1
 /OunBz5vas/M47cFi9vLqZfKDgRcYREVet8BYxSQ2rT7iRdHLHWRTpBYgTtIH3H4iNEZZN8Ji3M
 NDUU1e8yMXUI4BocWU4ulB9j8AEY7wZ2pCyXUuZa7lS10mNBdbgTlYpJNnfRz3T3+xEI8n0C75k
 PMDteioN3XyqU7aSKIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:55, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
