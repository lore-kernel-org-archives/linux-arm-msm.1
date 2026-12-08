Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726495;
	b=Z0I84wbwqcdCLFoQGs48QO7o+woDPXzUW+0Vm0CkOdkHrTjeE2j7dGJjMzIC5UiAbdB2
	 CmAJFaih6oL3D2N+ulVN7mIoIw9ADty34coyPKrPoudTAmQ6BtwScOiXoemddH+boTK5d
	 q/rf95lj8Ro2Kd5QwNSS47A4m0eohaAWafAPPMjKPw7za73agEZ6Kd2oPPBrNjj9Ifzp6
	 +atfN6+m4SoisvwPWg6p3R3ot4lTRV4o+Q4YQbQRZK/exlXgrCwtEpwQVBm3GDagQN9WZ
	 Gr6gmu9R8D+ka8OdPuTI/wDxWnlxh1O66sjkaCuwponfaQHWwN/LWJ39WBP5OMbOogg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
	b=ivfK8i5DZBKlyZobYGzkr2P0CXUFIdP/JqFQYwJvdqENllCAmGimS20oejj3oKCOW2ZG
	 aEn2rrn1Tgywan1RM9r5vi4lO2FGUEd2wzlvI7AcF1wFx+fmFGWQJ2yOoaVV8cQHCjD50
	 Dk79b5Q7ijyl07KfnNDRZkqk6CZjYaia46jWp4g7vAlF79MFg94yD7qN72EZoLG0fSpQJ
	 B8qz2jYpXgADKtW7hA7SDkNLJvqm42DuPqkU49y9qeUNQ+0DL8DGowA/Vyz/Gq3HCYWdN
	 1Hje8odmKaP39C8mD6YMWQ817UDJ8Kd9O/h53wcrcJiDi3RMRRYHBFsRG53GjyQDafg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6CoHIf0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kgHjOJvD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4689D606A339
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4689D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6CoHIf0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kgHjOJvD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85rmYY2547709
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:41:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=; b=Y6CoHIf0Ed+XZx8h
	5a+kvYQ/e7Ntvr4g18P5pLCx7a+oF8/elxvisrBmaalX0npa2Ecb0HYum7vfUda7
	1uX6aTOcfBz8GDh+4I3+q663Sl78jS0OKM9FNcGtNqIpuIAi2UtA5GYmhTil4Ssw
	30rWIYu9FGvLr/HQ4aX5mHcVdeQ6bNS+tz81zJ60il/SoJEc0PEBQ89/tBW0luZG
	p5fWSiAwU55X1mgTmdd9sss+f9m87GWG8qrShsYEY3YNdH10UEcHfJmKwk8xMTob
	1E8doYvgirJxYtxNPs3JlwJsOyA9Iz/1Lsmtkrwphe7wY52VEpSmVcWtc1tdaXNZ
	gPkB+Q==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3b8g4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:41:34 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso1124426b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:41:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796726493; cv=none;
        d=google.com; s=arc-20260327;
        b=kNYTBGkIOOIFR0+AOR9BTwBvkVLEIyKV9wUoFj3riwCW0BR1rPoL7XWBU62rxL32+K
         cboibfFfCVk/4N3iOm9ZggVSFSwm0VslkLrbtzORxgfMj68IYGg4c/f6TozaJ62HqM+s
         GshJpnvslSQP+psyqa4mZdrxBr2ZyCS0+8wzFl8Nd+d6IGMRslXCPXuB1XLF0Z4N4Fbw
         DgVApEMIycZeZbG3UbytVYyTa/ehWw08jsxgXdV1Ru3bqoqlS0SCqs70ozSbqLTeeBBp
         qSaT8LF1HyDLhWilC2n11uS20d4SLv4fOrAQ5JuwQgl0JbO47luxT/bsC9s3b5qkGrcd
         HycA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        fh=faLRLIgNNN+mmLUADfydIsLSaPUjlizaagcMk5eM6aY=;
        b=kBniuOPEsOGUwKFoBC8uWk1fmLZivekMpkPYE3wA9AF0ARCn3kxJYLLDBz5CCkaWgj
         +58MRC+jd0XTvMGtAeBUi8z7jRcmU4UwHiH9LzrhUbD+KqmHhxplpaxbKP39T0fZ+EN6
         p8DcSqg16VBuOkTkTl6I95TddFxO2Ok3vzWPvhO58K1kRFTKOtNFikOPOVtNRhw+8EQC
         nmiF+Cwy2kvgcNFPoCVlA0o14zIaZOeYleRIL7a+dTR4Co0FSRyFj78/+tG29lqKSdDo
         7zhrpjoNAQkCd2z4MDrqzjgIZ+1kWVWCpZ15ufXeou6hHlY8mFEMtCDT5Ve3EEj2v6e9
         +KmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726493; x=1797331293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        b=kgHjOJvDwJ0ncK3xWi18ranVJpmZ+fj5KxpL2tGoYoWT8nD6ZWhIARuU5AvlRK4rtk
         NowrF3F7PWum+Mb/zB5eNfUFg8Wc9dlp2LchaJCBnCKJknNI/q/MFcrOV1VWIFj0CN5k
         hO5VNhf1ekbpyWjT0L2Z8NMiiZbiy+HbaQpwDhZ2IEuocInq9Id2hNYHq84e3eYYYmIX
         UR9ptSSPPAXdjlYVUdAHZQJh278MsD23ZCGAHE3vJcZ80BOFygfgJBIdr8tVxgSor/5B
         JDvSk+O6/SOAzHs1twu1fSX8mrNzhiOsFJnc9q44fC+o8qUPXJonKzhwJbKCaHQ+hHft
         c1mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726493; x=1797331293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Q7JOrOlv3Ep7so/0gdhWJIFst0lJwlkj8n4pfX9QYA=;
        b=xVmv71mj1jN/WcFCTkfKjEgtmp0RNLxf0IhffRdf2j/lGIqu8AyM3FHg2bPWJ1KyXP
         lAAvBDtWp1NgtwJNdeUdEe6u8VGZ8LcbldNi687ySst/oaPJ45iwU8VocMmEV+ByK5dC
         EDMLKG3/MO7piNeEVNu/8MipapMq+2zmpincOy8aB9nw3PhF8QO3FbfiBmaP3oJiRTuW
         7RFaNZxsfDHY5kUshxdHqtUMvM5lICq1GrMi0OGbyHCXOZAS61WR15N5+3R1zhYsH2YO
         16RS6c8DdZ+AIqIXMQYzQFV5JQX7ty5VTCY9YyWAPQKz1avaJAuAybqK2w4XL4Y12cos
         X1AA==
X-Forwarded-Encrypted: i=1; AL+hErF3T+cRXssEz+AG7cqaiDQJl5Rdsamij+C6NvEHS70SSWSh5JllGhHBV/lrKIUneNUVNUFaM8YRFsF4YGJ7@vger.kernel.org
X-Gm-Message-State: APuU4Z/FxrRpt1fu5Z6Ho2eciiC/+khkvenAfBuHYwqG1fq6aar6eV+C
	gRA6Pg/41pMwiUmt++1CKTTBxaUkce0kA6jvKWQYGmKVArgKSYwD36EYCMOup4Fy4KhULFIPNXk
	TZUx1D/N8yKJYxsfLV6lTvIaTfQs3mcYTmMJODFk+j/CTkhqyDAyKB1Zy51/IY17KYVtYDTpMVZ
	PFlbq60FavQpwRvJuPhaE4i1jNz0bAI6TMHR+UlfUVme4=
X-Gm-Gg: AZFdTZekf4/+t7C1O9S2wOGRDtMtsD61rrjqg6YOlDgJ2q+tMY3af4ZASaOIyfbLSlG
	hhKvdfX09odwvibjCCOYiH11ApWYrTTI3V90drxXFf0OMcePxOxxZ1mIfQVZ4RsjA19+NFXxE/s
	NYzfQRUPbs0CFf+TLT183+peaXswD0qZfw6YrywMjOLSxuiNIwTRkzZnx9zw==
X-Received: by 2002:a05:6a00:391d:b0:874:705d:f640 with SMTP id d2e1a72fcca58-8de2e0efe06mr10937222b3a.34.1796726493085;
        Tue, 08 Dec 2026 02:41:33 -0800 (PST)
X-Received: by 2002:a05:6a00:391d:b0:874:705d:f640 with SMTP id
 d2e1a72fcca58-8de2e0efe06mr10937195b3a.34.1796726492611; Tue, 08 Dec 2026
 02:41:32 -0800 (PST)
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
 <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 11:41:20 +0100
X-Gm-Features: Aa3M54pQAt_n3YY7P1P0gBdxHXv-L32CJ73Y6aoQ8hsrD-VY7earZpXagLAQBmc
Message-ID: <CAPx+jO9FfkW=2nVh-gAyAQ-PrVZWGg3vhU8eGFGomLoWgMS8pA@mail.gmail.com>
Subject: Re: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On
 during host mode bus suspend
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
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX9X2c3Ax/jjQ9
 PqKvGlL9UAocY8VXse9FE2OSC9jMC8cCI4l2Mhi9FLGUCVrZrePuFl0tl6ub5uyYi9fn9nkcB9b
 mcRjxLgPFjbJN6neXtMMkRsofmpr3jVxQYiZxmt93cpHp7hAHsXzP5uMgoXtfvuOIl+L5uG6esW
 v/9Nj2PPDgZ5N8dg2iTcxiZ57n0L82TtZJBCS4afytPhjUZr9Qxwbahp934QbTU+lZxiAdikILb
 mwaFRxoTR/9MfI4L4L/a9TyhQ1a7/G3HKiGvsPvyBlPjQPyiUaEN/1DK71jlBtm1YPmhq1uATec
 LHb1jArnG6ZXRZPy3X2d4nqYMjB6EVkkZ0Z+LZmnZNmo+o9YeTSPm9KSaU+l/nN2NGKYc2+BKNW
 PmG2yzw5CwFS8czI9novCc9wqBFRBr8YkEMvWDPg+7AwoRliVS4img4fR4EyRhCYbnXyosITXWE
 auiXGkSZvIYmeYfycZQ==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17dede cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=rPNMpdDBTCUBxUi8fCkA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: 25jIF1EY1p8LYcHgWbjKWSfCuQSZIz8F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX/DaGqQoWJ8TG
 XTfathEvqZmopsabLKzIBDU/iCJxBYmtSTf80fvFFXho8h8tB7KnKrPD2za9Wp9AfN64upbOYGv
 oMDBLfr4BUm1Osy7uh6g6uTsI+KxhnU=
X-Proofpoint-GUID: 25jIF1EY1p8LYcHgWbjKWSfCuQSZIz8F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080035

On Tue, Dec 8, 2026 at 4:46=E2=80=AFAM Jagadeesh Kona
<jagadeesh.kona@oss.qualcomm.com> wrote:
>
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
>
> When we perform suspend in host mode, there is a xHCI crash seen on
> resume. During bus suspend use case if the device is wakeup capable,
> the GDSC needs to be kept ON to retain memory and avoid SMMU faults.
> Set GDSCs hwmode to true to keep the GDSC ON during suspend. And set
> it to false to ensure GDSC is turned OFF during cable disconnect or
> non-wakeup scenarios.
>
> Co-developed-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe


> ---
>  drivers/usb/dwc3/dwc3-qcom.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 850e377aaab6bca8f411f0bbb6f8dda5de8baffc..0b514a6b2869150807ffad28e=
f4c04da42bb4067 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -13,6 +13,7 @@
>  #include <linux/kernel.h>
>  #include <linux/interconnect.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/phy/phy.h>
>  #include <linux/usb/of.h>
>  #include <linux/reset.h>
> @@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, =
pm_message_t msg)
>                 for (i =3D 0; i < qcom->num_ports; i++)
>                         qcom->ports[i].usb2_speed =3D dwc3_qcom_read_usb2=
_speed(qcom, i);
>                 dwc3_qcom_enable_interrupts(qcom);
> +               dev_pm_genpd_set_hwmode(qcom->dev, true);
>         }
>
>         qcom->is_suspended =3D true;
> @@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, p=
m_message_t msg)
>         if (!qcom->is_suspended)
>                 return 0;
>
> +       dev_pm_genpd_set_hwmode(qcom->dev, false);
> +
>         if (dwc3_qcom_is_host(qcom) && wakeup)
>                 dwc3_qcom_disable_interrupts(qcom);
>
>
> --
> 2.56.1
>
