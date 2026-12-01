Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121076;
	b=JNxaMgjhC7Lriiv8DtUk7rDpE69mdSnFkqM/SeTRETuduzxsfcbLUOye0vbtRJSyMKwH
	 jV7v7AP+/beFyaJj6+iH98t+fSn5r2UOA8TGji98qTk6e8hvjciS1Tml/EAz2ddlz6ro4
	 5WRuZ5zhoz5kWv01DrmJqSIQBuiBlKLW4/HMEa5UfTqLUKghp+ARHfLmb4c3WCY6zTJyQ
	 X4xgkpHO0h172jKDge//nWHspFEj5BdKzPnLXwbtq1KmVNlUK0HNOF7XpphVOEkop4fVd
	 fPCl2Ut1QMrJ4RGP6ytJ7gLug+8fWTSP+Q3NWeAIqlogxScLaBLOrsx6oYDQqBEEC7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uG3BR9PcI21xtNvvjsVpxjzZuEW1zulvt6MFd3DFKac=;
	b=eVTrxvfasJUlbaHdc3dDwPmVNdTEbSRrPN8jf6ch47bOvFZKWwf+TODLmowOOlb/r+YE
	 xGNCSJ6AQixhyBFAjBNKKR3Ohew80UTb+lIiebDjrSGiOv1j+vV2DvaLWskr5Pcm2r4YS
	 2x+cWosaDBwRWeXGGxezp/+eS0mYeitcC3W+FDUU/7ISNBUE/kyxx3FRnk+a4keenFVyZ
	 VHMW4seSDpZ/gvj0BDCb48J7e/Z6p0aUcTSJs+g7KlsvNa8WGry5ZdvfAeTuihNP19pmc
	 jYBFX1WHAAEdoz1tdXYmMWr6WZ9Ihhxm9aTBP8yBwv2o3iZzEXD8sLzUHFKJBDVWDgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mo7rAgqx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tp9XzcDs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981BE606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 10:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mo7rAgqx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tp9XzcDs
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1ARWDv3032822
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 10:31:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=uG3BR9PcI21xtNvvjsVpxjzZ
	uEW1zulvt6MFd3DFKac=; b=mo7rAgqxbVmJtvG1sgEAjbyH5sslDNiseNPP5/sx
	Rs/B8dPXxxGlvk9GIKy4lZPzgr6/mrJdSDyQZVq1QLNhMiOJqsqZC1nm2y2O9O8i
	WQFUdNrbtlqKm+gEPhc+vbE6zqrHGltnbtrBM+/AqgfDlnTNxSRu0B5hnl4NTb6o
	cqsQLJxXBNLbB+VGV+tc8gelC5v8++m0u85RdyxwC3rfgWZKbNsSjLfa4ShGTiq/
	gmTWSC54+NlP8MkoY7SPJ4ayPDETK3hAXu2grf5TO6btDRVJxY998UlXNReFS+v+
	BhM0K18jweFD8G0jTEwoCroptsZhVYyUqnlt4WNEP7e9jQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1gn3r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 10:31:14 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5bbce6a34so721571c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796121073; x=1796725873; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uG3BR9PcI21xtNvvjsVpxjzZuEW1zulvt6MFd3DFKac=;
        b=Tp9XzcDspkH7mAb3BXHgJ2zfXK9iEqRhp59fCPlzazXkNdIWskx5rTfOrGwv2rWVls
         iMF1YZPbMrvGGPvuJsO2Y3YD40EoX0dTh7TaoPnRQGHLW1sM2U4BaZM63B9gxMMSl2Lu
         AMa0UbEGeBU8MApklhBMqXMna0hgNduAKyTHBl2LNfpvEXElIOPvD8Y8h0r71xH6YsWn
         sAKLMBCRSxFp7QMOmW/5tWUgifk/pdinbTr/LVt9f/gVV7LQZEXsPgbToZ4q72Om0XFh
         r3E2Tq/9hmVr6IYCoZioGRKUd66uqmXCv9KUwff3YMs4SDpTLrAMblrEuKRQB56UNjjY
         Cc9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121073; x=1796725873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uG3BR9PcI21xtNvvjsVpxjzZuEW1zulvt6MFd3DFKac=;
        b=s6ub2I9GzYArwF5R0qMFMOlarbNEe2o+L1Beal51ssoBYXz0D88pz3UIbaIkZUZkIs
         MSU4iyYnCEVukFsu580VDKfH4EuBZvhVQh+s18P4gusfua0Vp1gjb1gPtyCrkdEyzY8F
         npImAZvhNwwzFaFooFIW7VSseqNp4RuLv6lICzGWDyk8v0EnDucZddz2H/rBflI2wsPJ
         LzLPQVS5uXWn6qTvqFRdfft1l2CxXj4D51zyddj5aqFBizL1KceIcysEnRmsvh1i7Gxj
         c7gIbvQKxEQz3C4o6cBr8XxYevOid8kHiLzzMyc67T9U37YU+cd4EIR6d3C+8r6J5YLx
         sPGw==
X-Forwarded-Encrypted: i=1; AL+hErGgm/lARYCuEKHV8hobf5w3LtebJrV2VNeK7lJYzeVCHWr94yFf2eU3wqr+JuSOqzuGzpxNjVoZtyrrgwjc@vger.kernel.org
X-Gm-Message-State: APuU4Z+db248GYp/m3dC76lROkoQPJpPVYCf8ls7WA76DayKk0Lx12PR
	PZFTX5qZFa2zZeQlPeSPAfnCY7ci/OwT5vgyHipj2FJqjyxapo+Rbx/CXwGbrA2a9GsRBTBWNJx
	nep+fnC1OuU4jVh6oVZiXSI5evOrp8wHSWq6/Lzcb2tPTM2Lgy15dkdxP69bwLa4h5lHH
X-Gm-Gg: AZFdTZfEq+CSiu80iFobXvokLeIVGd2SRFFugyrLLUNDqx+fUK63lRTI488wjI535RT
	GVQajtJ/GccFIjXmgwzBckWxarW00T6dwCGI1hVIMWLUde6w6lzNtPX0LNzM4rBgo69KzcCMzce
	NMmWyknFPihpGXP+rLSMf37dbPuOn2gUqRUUIYCLt3JTdnnsnoEKSN6BqVWn9emdiaEI8A6RLd0
	nKwh6v5V194+aC/ODB85qOm/8/h1WR3HS2PJv83lBpIBts9Zpi/5qQuaPu2hY0DeeSVP+BIYHeY
	D310yoPjCQIvsuFVzu8Nkr9YzVyB+c0XKdB8+er625MQ+SUocxddP7jUsvtH9ne9RhuqYoowAgX
	yvsRbW/jxxoxMpY8HEYhznOO+cPqe53hAYTJBA9Y6lM4FbZLCRbMhdlcOY7midTI8xG2JAXNxrM
	MY3RCFRkyAWT6bjXJGfw==
X-Received: by 2002:a05:7022:23aa:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b55688dd29mr49128599c88.19.1796121073223;
        Tue, 01 Dec 2026 02:31:13 -0800 (PST)
X-Received: by 2002:a05:7022:23aa:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b55688dd29mr49128554c88.19.1796121072647;
        Tue, 01 Dec 2026 02:31:12 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm81908757c88.3.2026.12.01.02.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:31:12 -0800 (PST)
Date: Tue, 1 Dec 2026 02:31:09 -0800
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        peter.chen@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] phy: qcom: qmp-pcie: Add qref and refgen
 regulator vote for QCS8300 and SA8775p PHY
Message-ID: <aw6h7eCt4jFsRCI2@hu-qianyu-lv.qualcomm.com>
References: <20260916102023.2054761-1-ziyue.zhang@oss.qualcomm.com>
 <20260916102023.2054761-3-ziyue.zhang@oss.qualcomm.com>
 <ded7f87c-74d5-423f-acd9-efa83a472c2b@oss.qualcomm.com>
 <avv8Nx/ikeIML9DE@hu-qianyu-lv.qualcomm.com>
 <138f4a0e-b5ff-4f19-bff1-9d33c57a734f@oss.qualcomm.com>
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
In-Reply-To: <138f4a0e-b5ff-4f19-bff1-9d33c57a734f@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: NogCWI_zqSLWZ_QCogCaqzpo7Pe93kO8
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ea1f2 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=h7EO1WJoEG8BfHLh9ukA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfX67fPTrrtbM7f
 kSKJGD6ZmBzbrSQAvhGVO8WHMgNXxiLGF/DsOCS3SvM/mmunSe9wZPkumtcjmuJ21kEVxGM1Paa
 aYaBy3jGzYzwxvzdIshsN9orFlAgwMQ=
X-Proofpoint-GUID: NogCWI_zqSLWZ_QCogCaqzpo7Pe93kO8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfXyOotQV1JbXFW
 vzTNOoLvu0VrsKj5DkTnqieqATYNEoSduUSeig8SpL+6OkiSIy+rfpBnpZkxqjE89QQug98UaU3
 BV6j7joqzT7iW7wFsa/Scm1DNRo2NzhzfHjG6X1Lb3wgBoJZCXz7BJwLPZNwEjWw1hruEeEMd7b
 baE+n4VLV4m00aDOJDlGQGgSQNsrrvXVNWIZaGyl4mpHt3z4+onwpuO1bOjPmimIo4Hnjm8H57D
 hI/RYNoDg6ia8q9yRdvLK5mtNcyjFO+5S3nMd7DV+K2LlmOOSiDZt6paHvCsAVUiJAogIXpOLG7
 BywcCCfurKOgEipNJj+wBeLrd28/670oCKwrE1ZqxB5kkPVU8l7AY6JJlQQJwVHyP8O8DuOiC/D
 5YOSHX1MnfV9oWOKU1pjX5gm5graKZqjJuOSYNntXx8wU7N2r8IblKIscjoLkL56u8eZ9ux5kFK
 xB6d9ch1fkpFUFuQtTA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010041

On Mon, Nov 30, 2026 at 11:16:36AM +0100, Konrad Dybcio wrote:
> On 11/17/26 8:03 AM, Qiang Yu wrote:
> > On Wed, Oct 28, 2026 at 03:37:40PM +0100, Konrad Dybcio wrote:
> >> On 9/16/26 12:20 PM, Ziyue Zhang wrote:
> >>> Add a new sa8775p_qmp_phy_vreg_l that includes vdda-phy, vdda-pll,
> >>> vdda-qref, vdda-refgen and refgen supplies, and use it for QCS8300
> >>> and SA8775p PCIe PHY configurations. This avoids modifying
> >>> sm8550_qmp_phy_vreg_l and breaking SM8550 and SM8650.
> >>>
> >>> These supplies were missing from the original driver, which was found
> >>> to be the root cause of occasional system crashes observed on QCS8300
> >>> and SA8775p platforms. Without voting for these supplies, the PCIe PHY
> >>> lacks stable reference clock and voltage, so the PHY never becomes
> >>> ready and initialization times out:
> >>>
> >>>   [    7.303119] qcom-qmp-pcie-phy 1c04000.phy: phy initialization timed-out
> >>>   [    7.309948] phy phy-1c04000.phy.0: phy poweron failed --> -110
> >>>
> >>> Note that due to a hardware issue, QREF actually depends on refgen3
> >>> rather than refgen2 as documented; refgen3 is therefore voted manually
> >>> via the refgen supply as a workaround.
> >>>
> >>> Fixes: a05b6d5135ec ("phy: qcom-qmp-pcie: add support for sa8775p")
> >>> Fixes: ebf198f17b5a ("phy: qcom-qmp-pcie: add dual lane PHY support for QCS8300")
> >>> Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
> >>> ---
> >>>  drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 16 ++++++++++------
> >>>  1 file changed, 10 insertions(+), 6 deletions(-)
> >>>
> >>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
> >>> index da83358c97ea..ab81c6e584a8 100644
> >>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
> >>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
> >>> @@ -4094,6 +4094,10 @@ static const char * const sm8550_qmp_phy_vreg_l[] = {
> >>>  	"vdda-phy", "vdda-pll", "vdda-qref",
> >>>  };
> >>>  
> >>> +static const char * const sa8775p_qmp_phy_vreg_l[] = {
> >>> +	"vdda-phy", "vdda-pll", "vdda-qref", "vdda-refgen", "refgen",
> >>> +};
> >>
> >> I think we could grab them unconditionally, as QREF/REFGEN appears
> >> on most/all SoCs (perhaps with regulator_optional_get so that we
> >> defer the correctness of this to dt-bindings for any specific
> >> platform)
> >>
> > Do you want to add "vdda-refgen0p9", "vdda-refgen1p2", "refgen" in
> > sm8550_qmp_phy_vreg_l?
> > 
> > What about this patch that adds "vdda-refgen0p9", "vdda-refgen1p2" for
> > glymur, https://lore.kernel.org/all/20261104-phyrefgen_1104-v4-2-ba508fc6ab40@oss.qualcomm.com/
> > Do I need to remove glymur_qmp_phy_vreg_l and add "vdda-refgen0p9",
> > "vdda-refgen1p2" in sm8550_qmp_phy_vreg_l?
> 
> I think we can ultimately just have a single list. How that is
> resolved depends on which patch gets pulled in first.
>
Okay, thanks for your response. Will respin this series.

- Qiang Yu
