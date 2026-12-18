Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632406;
	b=ZN/Eoa1pbOO/NO+Y4ZYuOkMeRoNJkIj8VKtBRrjm5GsbCKRKL603VU2j41fQzjIJrEAa
	 gfqgx3gSq33p6zB9tj7GfWegxPKNQcynJDNfYgGAncEL3C16edLiUPIpF6mj1SsI6F4ZI
	 l8D/IwTmUzOPMSjY7jI1EAQ5caRHWCQ95vzcvGeQImIRzSILM2OTFsFYunMRlWJObZNmM
	 sXoLuJfvkiYxAqrQLjB8SlcITetyeTGmVXXjDwHxdeO9sU02IgxaiR31avw8d3j0f2US/
	 Mkbo3CJEJfRNz1r+zyO9cZZQr4KSrOEY4A1+E2KnbQbEoGMA/gCeuPBxCDQlAFTrB0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tPsXmmhm8be/kmFvGvbe1crHjWFDBgAGckXfq4F1D5A=;
	b=byUCqkMDSL0eAwKleQkDyBRpMYKprrwFRSwVqZpgVbeAUTqKWE9z9CWWUw0i7Henhcb/
	 YlE+wVtiSqB6Fz74PryLAF3sJEB/hsc+la4oRFSSibWbqAs1wIYzV0F+YZJxLUr9xL9Ey
	 l4o/+DZIROxMY6DHxv+g4r/fdd6AmWayFIUHJVqjNf2KIOlYj+rdvWmlgqCUgZ2dsQdKn
	 +j+8SbV6iWAqj9a/29a3GKh/S2TAGGWOTZmTO8GrU2Zn6fLeHVt0ZqH/KItOYm+RMqBBB
	 vdnqeg4gaK1+gSC1vsGWMJPKxAngMaIKgmKTmjIW4RNgKWpAiDceWf88eGqV8l4ABUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KX8XEyKt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LHHMAUOO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372A7606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 22:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372A7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KX8XEyKt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LHHMAUOO
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJXAEn3158425
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 22:20:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tPsXmmhm8be/kmFvGvbe1crH
	jWFDBgAGckXfq4F1D5A=; b=KX8XEyKtPBK1n19ZXFnzHjlZhbVDkWbRLY0SA0cA
	9W96pigxsSYcP3zO3l+dQuobNNq8TJIy+cJgdWcqKt5gPSGfzWA3eu7fXKKhzDax
	3zArd2kMJ2YXEstmqnY0k4CB+VAW3vnjvI+99fy8Ncq+XsXWgdfG1kaBrX5tEt7T
	qfAxhDpVHU8ErqfJuXR8Tn/Neopz0HPfRC5PmltQblrIpMSRoM/XpWrXfHfZuX4J
	GeKufmsI59pz9yimF0+CoAtgy9QfneVpjs4cm0tiU6akIOP3/tawIakvHUho3uUN
	lkyEooWQjZILb50moP7kgHRliDw7poQVI69U0OcJYGaX4A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8gac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 22:20:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b0b5cdadfso318510785a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797632403; x=1798237203; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tPsXmmhm8be/kmFvGvbe1crHjWFDBgAGckXfq4F1D5A=;
        b=LHHMAUOOyZP5XiD4APqsi1aUkIy2D5+uRAfdE4ORab12liHqTslkvt+eRAHNb1ZqTq
         zZ65xE+ddzknDMPQOFe5lvwTfcooX3Qb+byKvq6BMJljm7UScEn7RfFerDChwUoqh+9W
         RZYZmFdwbTQkfAzAobULj603Dym+wyoBp5z1vrx20CMtKXbx0Ev6wsk4/DL4qSjv2HCE
         B8KxfogHrTadXDEqjsboPTcS42NzAI1fjBMLp5QR0darD4Y8ZLVZOcb5CE8kG0gNugCg
         cndX/V3KGhr7ojAo5TN0Ok/gbH9uTcCPifgTDX47mXgVZ6fXSKSA6yaancGEYD/ZbWs+
         yYrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632403; x=1798237203;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPsXmmhm8be/kmFvGvbe1crHjWFDBgAGckXfq4F1D5A=;
        b=x3EJgHhsCBc2R6lqg1fLAhn8uKcL4a3niXMfluG4gV74ClGgxeKOgCl7mrebWTjQtJ
         ddLgy4OaGoKOzazBTomaC95GEKr3zHInzNkByqHOT5hGqcGNprNZyf1DDrS3CGH3+3J7
         NjDkY9qYF3eOpFcj32gKueDz40mk7HIdKE35pS5HBSFckMuv1ow+Kylo6RHbOz7HXTxM
         vwRL8nsc0T3jAOitOpjqCaWLiwDj3QfXV/eLurq7m5rwYacI2H6QzogyCy7LjgnAHjQC
         QDfli5y03TbQ5VQvBDE5pnG5FFE6koGbHGzcl9XV1unqNNhnj3HzAGIZ3wUVzNQYfzR2
         DYmA==
X-Forwarded-Encrypted: i=1; AL+hErGQLpj9w/IkS6FSBJGC6AVWYdjoT2SmtpxUdVGMVRHMrmyglQwgWsuRPQjUF8kQGpEM4eJt07T/6PQ1hQrs@vger.kernel.org
X-Gm-Message-State: AB4q+uFeJiJiywsswY0gulIbeV9oJqy8O+CB+BAkZ2NrkOjqFhMDmnuW
	pRu2eDmLN5oLkJFewU/QBqCyn9hpjrLtcO1pDbsQrv1toZp6sDJYn8abnKVhEFQgINs51mwxOcE
	KnmhOU7ntHP3vGCJScmYnTirmfteHevKLJC9zJM6rwxk4CyG4GUXfDNn3C8+4nsINGfP5
X-Gm-Gg: AZFdTZeXB+dtV77kww+8lYJdpbK6PK6TP+XjVsDxpr24ruvzxGb3YZfosZ6Q5uE2Bv2
	3yQuPzoGUeb4lJIdV4rHY/jW1x9hPlErmLVjVnObnuaevCJpq7ddTdz5JdBZ5il6y6XoeJxBN8K
	1keV214Yht98yqPrgIV6v1vO3+rjpwXUIjSc6iLmqFakcIcZUA/gl+sq+O+hU0H6MtGmq5v9BMe
	vSZD54HYHTgHnVXJMAWbiKEnU/S9ikI78YSix22f2861dcrgnKA6Xr23tesVZEm1UMRNB6RSIE1
	FH1Bk0aX3HuUMnElXU/GXZESiBwG7se3cTZ5TSW/GRxwhep2Y728CUYQeoNnfNWwVixZ4q7TOGM
	WMGnZqymjJ4k6/kR5FvW/TI8QlYZJY8wj8EbXntAORD/f5CjLyxrK1dsS4rQ01BUQrT+2DeBAtt
	RyhC226KV7f/joH/FYueGfcQ/bHVhUuC5IrX5cxskQTN6JVl4Skn1LX1hLhofWhIXi9IioiJHm
X-Received: by 2002:a05:620a:45a8:b0:94a:d0c2:ea56 with SMTP id af79cd13be357-9515be6f18dmr249514785a.9.1797632403271;
        Fri, 18 Dec 2026 14:20:03 -0800 (PST)
X-Received: by 2002:a05:620a:45a8:b0:94a:d0c2:ea56 with SMTP id af79cd13be357-9515be6f18dmr249508085a.9.1797632402652;
        Fri, 18 Dec 2026 14:20:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b26280sm251631fa.3.2026.12.18.14.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:20:00 -0800 (PST)
Date: Sat, 19 Dec 2026 00:19:56 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH 7/7] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
Message-ID: <k2zgfadvayzigwfxykupdjsvkpqdj7awuegtialkfjf2lpdey6@spjdkct3fxe2>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-7-f84dc98cad59@oss.qualcomm.com>
 <c2dced84-49e1-413e-974c-395250d2d1ef@oss.qualcomm.com>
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
In-Reply-To: <c2dced84-49e1-413e-974c-395250d2d1ef@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: vx4UB6ji8lFDAcCj-ksJrI_NW5a7qKRw
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25b194 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=fFcQeCwrpzcM5r6iWIsA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: vx4UB6ji8lFDAcCj-ksJrI_NW5a7qKRw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfX0xJ4SIBtNW6i
 WklJ9W15U9CJVlg65LJDYjEI+IiZPu69cbg61Z1jf9/iEogl32KckXcP2MhqtciPOie9AAs3FDa
 069GrWmrD2xRABkdVgWvrNhAx6C3iAY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfX5YFyH7kAo8ph
 rD0AKM2ZNy6k0Je4f+T6ACeEz9h2hMLjY+iduXgJgsrK2TNBmtfE09Cyyd93lhDuJJJpr2Jmuek
 L3j/d6cXqCLPQe9F+AwPFJRSmcsGt3SLmuwa9ehxaXAIYFdg2yk50foWt65zKf4ZGMS8o/X4SrV
 3yqilUE/Gluz4x+MLJlvMWQWgqdOPEEm2sXrA4sSnsTP2B0KccwwqT+zR6c603ntUJgvepH0qmr
 r7ZjKrDZHIPsXswonYd4/E+c4OpYFg99qmTNd6iaONabD9kPSS3T1eO9Tq8wDXy5aM6oKR126aH
 rJLqvcz/R9/0AoTxSpk+GzgfLTjex7jd6ZhAICgPE/9G4ZzH4g6zgbHhkT4i06FNEWkpqJKbc5y
 1cgvZwzQ6lxzQVeaL9Rc2vB8cohwyts/EHhtKXKcwoO9Fn4bRb0rsm3niBPmSf2UDqd86RSFp7p
 hLDugC3S0ZB3IG79vBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180088

On Thu, Dec 17, 2026 at 02:40:32PM +0100, Konrad Dybcio wrote:
> On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> > The video core clock tops out at 490 MHz instead of 520 MHz while
> > decoding 4K streams: the mmcc node assigns 980 MHz to MMPLL3, the rate
> > used on early (v2) MSM8996 silicon which was never used in the
> > commercial products. Both the video clock frequency table of the MMCC
> > driver and the venus OPP table assume the 1040 MHz the PLL runs at on v3
> > and MSM8996 Pro silicon. The 520 MHz and 346.67 MHz video rates are
> > MMPLL3 divided by 2 and 3, so both come out lower than the rates the
> > voltage corners are voted for.
> > 
> > Assign 1040 MHz to MMPLL3. Its only consumers are the video core and
> > subcore clocks.
> > 
> > Fixes: 4558e9b31909 ("arm64: dts: Add msm8996 SoC and MTP board support")
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/msm8996.dtsi | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> > index f1050d528957..6c5acce82a7b 100644
> > --- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> > @@ -962,7 +962,7 @@ mmcc: clock-controller@8c0000 {
> >  					  <&mmcc MMPLL5_PLL>;
> >  			assigned-clock-rates = <624000000>,
> >  					       <810000000>,
> > -					       <980000000>,
> > +					       <1040000000>,
> >  					       <960000000>,
> >  					       <825000000>;
> 
> Do we need this in the first place? Shouldn't we have a
> clk_alpha_pll_configure() (or similar, with the new driver desc
> stuff) do it at probe time?

We probably can. 

-- 
With best wishes
Dmitry
