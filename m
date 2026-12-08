Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726490;
	b=adoX4eZYnSiQdmrlRm5CQd/oK5EnGOAGj7UgSmSEdIlgS/b/9zqDy3z0BI2Y/A2Cpfzu
	 ssEJD9bx88ZXU1JzyZ6cUvWm6KGc7228oabsRChX7OXwPwUsDRSczHf+wR7UtC94feJ7T
	 SVRko4efYCD7UfHWmaRgHRblWjDiPT8XqZVRQ+zn11sEyKne9YuK5C0Jbjsn7AhPpu+pE
	 TOM/19QLJI1eKq6T4qmXScWL2DLp+2akccUG2Nzj2eteDpfUU/smsF0HoDS/HLT5Ku0nC
	 IxDHCQ+vTr6OF2Rh7SzVPiXQnBnaH7RKE0ORL2+IWz/iX5xoRp6yOtfpR6bxT7Cxlqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
	b=0QFLxStLLmDqKmkiB8Q50elGJ3W2uv8Qe2dAjVdSXLv94O+vtK9qSjHqawPyWXC+qje6
	 AAZK84uVyLP7r6nb3RIG2pyO9NPrSe6780dE2rynSyAblJ2+ZsjIZe9HKWaew0/xJAgjN
	 GKeQj/hJ+B22f0LbAn4DKawGWcG7ptDvor9p7Wx1XvgbgkzLFhE6HEuciB6PlQGN7Ndog
	 YEQg/fpeftt4jzFbEWmtUh9R9Rc8P/HPsZxRKC7VXlduLMUgZffLjePWCsHAat3FvSSQ2
	 4l3h/jAokU1OYACPxZuRtJ3M4jUUuSINQtbwJTQBYY2yw6EDCF/9y4wu0DGWvZoS0Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZWBArLR+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WoDaPcZR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BEA606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4BEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZWBArLR+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WoDaPcZR
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87owdD2448779
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:41:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=; b=ZWBArLR+Xi0x6fpo
	oHhHN6BOU1t6J3x8Nado/qFUzHdq4BEkYfomiJ84bSUsU3Zeq+tfOLjpDBep0kRs
	NH3H0sNKslHujFqM78E7Glm/Lp4q0WOCFK0t5hGBZ85ZL+TNXegofmJUX8BH39Yo
	xPkbo1QlV97aAdTa79U2N2gx+fgFXebhH/xvqttu5BOLino1LQ2nkiogvOCotKNu
	DbLrJbfBXP2rYyKeYd2aXN+1iYgqDJ3Z7X2wuEh1HyyEvGBZEEtm1Kv9k87pq52S
	GNHhdHMjXrch5d5U425lyhzxZAgE2pIkS15QXZcvoRKMYGoJ5y9dnkgQDyrMUbUM
	SOubOA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68md6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:41:28 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso681021b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:41:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726488; cv=none;
        d=google.com; s=arc-20260327;
        b=rMS4mKm1/mVWkeGpij58k6DiNtVpbtkVM50ZI6tevryJtKU0BaEMW6HwZPtva0Uuva
         OmYYyX/Rfp69yECXlE+IAadfM/9XA5IC1wziLOYrYEmqFPP1AhZkfD1JeSVeqymkpXuo
         V7a31gci5vs2l6MHbGuiQhqwGoyBXtarqRFRanHm9hCdudyOOjL/Zvbkgb+fSdAM2If3
         IC16mpDqgjGiC0j6zdzByJ1XzUcDw2t09uRvBufaQeSLWzlhkkqLaeGUxhYUPXr8QmvF
         /RucT0pTM5xr9X6xNduqq62erkLxX5bwb4Y1evQBuj5wDzcZPoMSUbTvjXfGfazk2mlv
         nbMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        fh=XEpBRgX61TT7E4MR9MrveB4h0zgnJbjS3whxGA/6Ap0=;
        b=BK2q4/Utxcs4s+LGfNDKs3ZDZiqYOYk2qV2XbqzQd+1r5mmoPTFJBtANnB78t4GzfP
         P2wfSzfYDWdC2BcVtSWw51l3v+0fwrc52uMRXm33yPmbSaciVOx3RNinE4PTWQSWBPDl
         /bsu1k1jhtrUDaZLc5pModD3iIDuGAg/Pl8oNtza3mvQLKiSsxth24Yyj5MKPmmAA60U
         h2qz3XToZnLtWa9lRmkpyLgh7ZhtCDpuQtT0YaUXy6jK1b0FfXgY5nVOcc0KCpy9cZrs
         QHiqC/rCtYi+UsjoJjCC+iv+QeXCDqvo+a2VyJ3WlRLeuaC1Ux8iVqgJm2MJ5YYu10/9
         MKDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726488; x=1797331288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        b=WoDaPcZRYKfxcs9z06RSUJS+JWRg5L97YidevtUcfsA3TVAXOF9Q0kQZOIFevfqxZE
         nNazOCpBizUH7Kwc9uWX3ID2pSmAq+ShfaEqjfH8zcwxWz95vjgLQyY/KJg1c5RRgmoH
         g1UYWwHPXrgxo8Zqi6x80v25xbNKAM9qtJ/UlKfVpVL+9cVj402g6n/yQxo1+GUO138X
         9FrVCkkIcmWps4vrA+p4qG/J61x8uh9nIUweOlzf0DgCc6JIm6dXcHU7tiuIb6O4anvW
         8VnmZgRHJ6WMPyaVqRI+Gjha6dgknCOc2oIe2flAUIRCAbBkCwXJGaDrF24AiuB0VOiv
         SCsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726488; x=1797331288;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OUSdysvoDChZPgaeedtfrCKghebo8ciWYLP2SZWiO4=;
        b=QVnSyUN4HMgxQav4S2Cnlt5/T11+tHW+gRfN4i2i/xe+7/cp62N85nOxnlPbpxRiGM
         97NSC8pM4SIbpB3IPr2ge6vZ7XXD4gMCmZVbs2y8meOhOWcY8AglQd4AJwlwbUmv4aEF
         RX0nAtLxBuejJ1kBlFL1PFDL/yjVYR593j8I4vVkWpXfgx6VyGJVD0ZWWdPiW5pp5RFJ
         jbscvxt1QBJlKuRHSKtXKmgxW3lETtg825Nd3TpeCVzflCL7DxTQmvPFbC2e6tMprZbD
         FZTx4lnG4pext7qGjqbDHx7NAUZClVbzuQ4mvwBeqv7/OChREcU1YpwJ6mLVp4M2KSwQ
         UNvA==
X-Forwarded-Encrypted: i=1; AL+hErEFkJTvPlJr/KaQjIWVxp98/GzkDDxsLVij9+nFRdf+GiNvXNWacFV3Zb/Sn/PFtoqr0TYpqRAsM0lOP5n7@vger.kernel.org
X-Gm-Message-State: AB4q+uE/6tG98Q5nxh1Fmu7vUufcRrFXxCCI96JBk2/aMKjoeNz3r5bt
	HCmn5HQMsvnvzEzvFMhjUOen07DS68z7eWFFXPOCDP0E1zAQfQDFKF9I8ajKnCYqMljoOC2jy64
	HegJUvFsDhNeJZMby19Lx2kRSjbpm9rUjCyqpOrlkeOx6i5yB/xQr06y723jLTntJh/aFOQ4pN1
	T/v/oBqe2VecqS8u8Qy84QMEOaoH+TbXSGwSJ7LtEAeSA=
X-Gm-Gg: AZFdTZfWvgaR5r9M0zk5mUSjv1WRNQHGkjQT6QwMNKJXdvhzvZ9w/BcjelWbgZKeInR
	hOYaPwg+4dVMs/BCc/dByrUruyHJ91MM/lqWJyxs56VqHkw+W0xR9P1VtpNuuVe4GgBlamxe2z/
	t2yahyuI4Qr+00aUscJ+o3qfC/C4ty4oQLTPydlnwhD+uftv3FwL9bXWpzVg==
X-Received: by 2002:a17:902:fd88:b0:2e9:199c:f800 with SMTP id d9443c01a7336-2f3fe845500mr16140745ad.37.1796726488135;
        Tue, 08 Dec 2026 02:41:28 -0800 (PST)
X-Received: by 2002:a17:902:fd88:b0:2e9:199c:f800 with SMTP id
 d9443c01a7336-2f3fe845500mr16140535ad.37.1796726487655; Tue, 08 Dec 2026
 02:41:27 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 11:41:15 +0100
X-Gm-Features: Aa3M54po2wWQmUc1KaE6FrbKxRelc_z_dqebU4nmyMk7ilGeoCpnZppYCGhSL18
Message-ID: <CAPx+jO8+JCNQ4fMqvGjrL6Gek8HgnUVA-Yz6JkBXBMhP1qzWAQ@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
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
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: n3nDA2Rz3Lac8w8aWlbnqyO3E27Ll6aw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX7RhSpNaXwNCO
 xvqY0zPZ5J9FOp3lHCSNEsesBSS1NjgWsEYnJZrjiogZXF1OEKzLjtacPZI6TGMZJGdBeqWe3Rt
 wrc7ul6q764e1i2yOuiwffJit0TXC1w=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17ded8 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=YItbXUUC7HZeSR3BX0gA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX24Pl9oUHt+rX
 lamBPNVUOau4nAs/Vj41w80Az/DkR9RkVcvKggg5xH6DhEdIaCwwdC6hrWNZgieOgIndoOzzpTu
 +8/5+yxGCuboORaIyYJ0KVMvz9+Qx1yy3+26dFmuK/uQ+trBMvGw79+OxLMhAAtlFHWDanjcfqA
 XzuOBw91bwwlTUGogaBCV2sBA88aOiDxdnrAMM+mPwclWx71HYp/rFOLEzIEWubk0axfNqBXm5p
 qYI6DS8cpJzuHmeIpeTb1ppnSziOwsL1DGtgQSukLyOspNBdVbK09o35RoVKsM43Gk+xKuI08yM
 HBsoBLjVDoFtJlbMPXbhNVXFE4UigtvT+H8nNVfk/5a2TsEP9aT/gAcuNYZZKh5gGesiahnIBdo
 53Osmv2Oitvdx+rkJ0yseeOBXfVxkPDlsmCCzqXnOCVs+gNJWTyr4JiXoY1DgnRwzUby55LDhre
 eT5+S0XadXbzET9WFAg==
X-Proofpoint-GUID: n3nDA2Rz3Lac8w8aWlbnqyO3E27Ll6aw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080035

On Tue, Dec 8, 2026 at 4:46=E2=80=AFAM Jagadeesh Kona
<jagadeesh.kona@oss.qualcomm.com> wrote:
>
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
>
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
> allow the USB consumer drivers to keep the GDSC ON based on the
> requirement in USB host mode.
>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe


> ---
>  drivers/clk/qcom/negcc-nord.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.=
c
> index 0e33737475d98f1c37853a5e234831d03dd50aec..78b5f551d61d7f8a5d363adb1=
f364135ffe1b3bf 100644
> --- a/drivers/clk/qcom/negcc-nord.c
> +++ b/drivers/clk/qcom/negcc-nord.c
> @@ -1711,6 +1711,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc =3D {
>         .clk_dis_wait_val =3D 0xf,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb20_prim_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1723,6 +1724,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc =3D {
>         .clk_dis_wait_val =3D 0xf,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb31_prim_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1735,6 +1737,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc =3D {
>         .clk_dis_wait_val =3D 0xf,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb31_sec_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1747,6 +1750,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc =3D {
>         .clk_dis_wait_val =3D 0x2,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb3_phy_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1759,6 +1763,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc =3D {
>         .clk_dis_wait_val =3D 0x2,
>         .pd =3D {
>                 .name =3D "ne_gcc_usb3_sec_phy_gdsc",
> +               .set_hwmode_dev =3D gdsc_set_hw_stay_on,
>         },
>         .pwrsts =3D PWRSTS_OFF_ON,
>         .flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
>
> --
> 2.56.1
>
