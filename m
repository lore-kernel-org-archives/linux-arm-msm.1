Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124105;
	b=E88vC8Z2M1ufjAU0ofri4uwimi5CbKsChkWbF/bHMMn9M66ZxMY2sGlA8uKjhWoyectF
	 nkEm9DDs+hVUNnQITccMVBajBMng7e2N+47XM93uVTGuPM5ZemOgOg4XYLTfSSoJsg7tU
	 yfVOyPTCSONh3o0Iyt9HG7QtaarLonzQ7w9CNeYMN6ntCDkYQmlCwKuDJRY11Wy07+8WG
	 Ftst5vzS6iM+mrBEfo7trmFGiVNIXbx+7skqP9EqFmzX27DPl33KX4GSMrE4hnQ01uiyo
	 BAVC9zUwkMAJG+mLhCptbxfmERF24QVVB16tlULAblqT7mOcx+OqXmuPq9yCUnB5ijQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
	b=QjlN8XDxpP1f2ASEG4xlUSOcmTu+SwojpVQR0vkMIGM6fo+cyV68aw2ffE2KtPC3Dj0a
	 +n8alboE/746yGvKnAQH4wC9fxb5/XQplsnkLWXVYlnj7QvOMi/zSVMbBexHwZRtonxfM
	 dHMyiZ4aYxjVurNUrk7HHu/SHCYnS+qWYEvLX+58hd/uu1+xJM4PeTh3cwpNAR0ekSPCE
	 efURLtjMEKlDtKRHUGFw5+PNROLWf9W4qf/NgFc2QslEmYuhL6BHPUf9vE+VvBbdR61QK
	 WirsnCJjJEx3/xPFE52mAHTJXO0+tRTR9+IQYRCmMzzhphMb+sAZrgrtnMIYehpRAlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PpiVjA9y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="I/nuFjoi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E32606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 11:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E32606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PpiVjA9y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I/nuFjoi
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQWWJ959424
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 11:21:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=; b=PpiVjA9yxPkUG7/T
	WqWwSJ2vS5JorQVIKUHGFJDiotcN6Nx5BMLbu9Jti+aeuiaoifSDQazzioMSN+ST
	9FM59jnNmo/iqO/ozemg6oYoNkQdQxX1rLHCD3+57iYKlzwoKAKvMJ+LlstgjOMf
	UknTJi1zobR6p/neDnkB3QcRTD/aD9ExvBqW6QnHmhmlU7s4b7hH2E5HiEHOpzKq
	kAduyPrRO0q0gW9LVQhgkMifG07fkWoAGYkA+ussx1Opdkh/LGdpsYtQkEkUIS1F
	TtYFbonXopoipWzXff1SRAmGiLrDAMhLNL9CTyY38Mblg/4sFYYc37YWqI6A5U8v
	65vAkw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa214eq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 11:21:43 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-89e05d31e54so8188530b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 03:21:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124102; cv=none;
        d=google.com; s=arc-20260327;
        b=LRzMhPmmziRD1tSFo95NEnvBpSTSPnT0tisojMuvwtRSiags0F3nyx+g8jNlPx9tbI
         p6OVYfvkoFJwXzh4X2h8xFaA98MMdF5rK+2L+YaLfiaQroY2mO54kT/V0uO3VPjk9SSQ
         k5PWmgIum1o32oJIinjExWFrkUnySyNFxn73Dxrzo1S7VrPHE4fy+A8cHUfOps7uY5O/
         42vP6qNtvsyZUXvWibWvvUOGTSjSPl7UvVEQfFWpxJXaYH8wam1VcGdPPSt0okJIIV9z
         kAgpReQPY53vzYFhqFoKMGzjkMaRTYlt7PFkCZQj/r9ZjjVaxqOc0VlL0npNc6UlfkEB
         QA+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        fh=zPrqXNUyAEbJQUJWMib6vpft2v1ZfJ5wKcmSG+K9uNc=;
        b=EUgXPtNaausiqbrU7ZqreRXaIBk7rJ60YgcAkQFwZfvPxWTvn4NO8C/7QalXjFzjcQ
         5f0nckcQiSCiczEWABqp2KIzS3bsRfo2u2wrtX7P8fDcMW75iNIH6gorkMJWopQYWGZf
         +4WYpyFqlSdnINi2LOWtFB6Jeqi7ATQh8OvtLAyj4/pzZwJiK72wqJEFIIQtejdkuwDx
         E/ocv/S5m23d2hcYICrR1JotEgG/ASbL+axiU1hobeB5bttbezoGfLJxInETUBc43LKj
         cld86M0gFsAH0+nm26G4HVlQPuGGQQJ1+jSDuaIAHjti+4awfIk7MxyGwBxhKcS/M4e0
         ZV/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796124102; x=1796728902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        b=I/nuFjoixOThRP6RRr5w/eBHLuOC1Ysnx94pDq4J4WhJoWr4dX0Gv2o90n5IBNxIo9
         Fahix8gj+M0In6TzdQj+VR7aGzQuVgrwvIC+JQpmt0gvo7nE7mKO0OpffQ0DAsEPVT9u
         nHyFYvXO7SiK3S43i6nk6IgTYZQdCanvIOU5mxJZF2EQkVtk28qXoyJELKKpzWDVezAU
         wwNY2ZITwIUEr1kEktfgBJExTKaDwaAzhZhj0lKC72yOhgDo2qcJpNUI5PVjAzM5ptIp
         A9BWzoaS8jS+rsTY9FSJI6A3whn1nTrG3c6Bj9kiK17ZyBjK1Ojfjb21/cCC6A7dgUl8
         tlug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124102; x=1796728902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gpt9EBhX6VaFq4ZZzPtSKYBW+92/C6J/9xTn5HJmSIE=;
        b=PG0vol5oUXPXBSBsH9tVcJBw2fL06Q/SpKu4Tgzn5bpoABiToaBRk3XslWzv8xE1Hs
         1DCH3tOts7p6NhlMR8+8kRh/vgFgTNj9JcmLYF6hr2g9GCAdEz1HJ5l75ZZnpjf7tMYX
         VUze2Pb2x4f7Wsxs8hsT1rWdKSmj4Nu2lzaPuf+QB5zzAf/4+KLeHVLU3ibp8eJp1E2b
         74F2sEAGsGcp+I/9nvam5yZjsp84L/nnwKvlkNkyb9l98JgFBh6+R18vMbS7TDKksupv
         ZxZknhLBdUjGNfUHkfeNaiF4d8Akq3QB0LpyJoT0zGpiS0KBzIIjKqfA1qrzxKZC9wtk
         rpxg==
X-Forwarded-Encrypted: i=1; AL+hErFUhNI96itQkZe+kgEIeZ7xF4Jwb5HWGQ1SKFHLsHIjCTwzuuW43A46AMg+7godX8I1XVq6EkwvXV5GqiOd@vger.kernel.org
X-Gm-Message-State: APuU4Z9Fz9WarDxAlA7EzwzlokCOYAkjMhfQ56afTShRlqQahs4rEhwN
	HAnW/6rl/Utp2hFyIEZ4Vnl8ctiusx3Sv/jLzgZowJO1XX0dk4kYwDpJtmeQ/Otm7Fm+NX7IurR
	ilBSyaR865rABxY996stH0V/Qt3LXVV3NYEINC/LrLnIojYzYDx4HLScG+PP6O5yyI1XFJzbRWI
	QgdwYBPDv0nUApgoSRJfW0JP7Q0WoGVxlf935kAZvSU6c=
X-Gm-Gg: AZFdTZdeD6bd5zuzcLLbWN5J+4+nBCrl6lX5aNtc+phYHISZw8iGt+lRYZup6AJmB3U
	paJUJVrT/hkqOBKikb+nvehOKslcg/umN2xB2y4CcyNry1fFeD0ymuFtZV0aY5kV4sTX/R8nZYh
	gKvDuFBXWTqvYRE6GFvxMtIwSilJPDz9OK1tuCmFBeqWFubAi/q5O5YM6dhA==
X-Received: by 2002:a05:6a00:14c9:b0:8b6:2ff7:ab9c with SMTP id d2e1a72fcca58-8c87c09e818mr32375222b3a.27.1796124102115;
        Tue, 01 Dec 2026 03:21:42 -0800 (PST)
X-Received: by 2002:a05:6a00:14c9:b0:8b6:2ff7:ab9c with SMTP id
 d2e1a72fcca58-8c87c09e818mr32375196b3a.27.1796124101591; Tue, 01 Dec 2026
 03:21:41 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:21:29 +0100
X-Gm-Features: Aa3M54obKiCHXX9ipsvzmxLeD2ab41juJaiUlS0azHKK4-sIOz4o3nulxhqxAj0
Message-ID: <CAPx+jO8zmqEo+VN33zk4+sAMLU6Wd8k+mUX32RDsihbEQ_d0Yw@mail.gmail.com>
Subject: Re: [PATCH 0/8] clk: qcom: gdsc: Allow USB and PCIe GDSCs to stay
 enabled across suspend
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
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0eadc7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=yxY-ol-KuWQ-sZKbbu8A:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: 80O3z2jkvg96HioGz4ZEwPI0mczWnk3G
X-Proofpoint-ORIG-GUID: 80O3z2jkvg96HioGz4ZEwPI0mczWnk3G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfXxkbGcAMSQnLv
 p7IZDo8jXDM+jrm6gHmbU7t9r6xBBp9wfRTEb8KenWi7zTAR5YZZscIoFXbKUt33CIFnG2Y+Y0e
 xwxvjtp6MEnZhAD+rRuDs7d8xdb0xoE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NSBTYWx0ZWRfX2nJgZVhu0OjV
 A1t5n3CX6FScXporotrhFiAHRR3rHsma+9NWfaS2fbVXt25fKJLa8u610oZur8qmRDYZTMQL1dd
 XTRdWV6VIQE5E3DMEpCD8CfGnIMIYeJdljkrhLwjC7IV7bifrkXh7asyZgSNZJ7mbuy7HuOxSy2
 scaoe+K2yx5toHqZGFTY92diPTn6sVjtcyAnEpVuygI90M7E7QwMs43HdKwtGgOp5LGAp68zrDy
 ZSJQwhcCxGh+mBbXG2aQGdxz1gJHgCZFir0p48iU2+Tkl9Or2IgTVb91czJX//zgGTbjZ3drGM7
 CVyD2IuT5lrHDSxO7YfFcn60KqBaP1dfpwEOIRZRuC8MZUtDzQoA+/H9A+D3Aog21cpEe8Cdhi/
 5ivevWklYkCjheWtqk/CL6S2w/bmri267GSDSQOCCnUNDrK1fUoYS87tKJ4IaRT4nrvfRNsaneX
 JUL9wxf89dl9azlai7w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010045

On Thu, Nov 26, 2026 at 7:59=E2=80=AFPM Jagadeesh Kona
<jagadeesh.kona@oss.qualcomm.com> wrote:
>
> USB and PCIe GDSCs on some Qualcomm platforms need to remain enabled
> across system suspend for certain use cases, such as USB host mode and
> PCIe non-D3cold. These GDSCs currently use PWRSTS_RET_ON, which keeps
> them enabled after their first enable even when consumers no longer
> require them.
>
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers request this behavior only when
> required, and clear it once no longer needed, allowing the GDSC to be
> powered off when unused.
>
> This series adds the set_hwmode_dev callback for USB and PCIe GDSCs on
> Qualcomm Glymur, QCS615 and Shikra platforms, and updates the correspondi=
ng
> USB and PCIe consumer drivers to use dev_pm_genpd_set_hwmode() to control
> the GDSC dynamically.
>
> The clock and USB driver patches need to be picked together on Glymur
> to avoid functional issues, since the existing RET_ON flag is removed
> in this series. This approach can be extended to more targets in the
> future.
>
> This series is based on top of below qmp phy suspend/resume series and
> depends on it:
> https://lore.kernel.org/all/20261113103111.156476-1-prashanth.k@oss.qualc=
omm.com/
>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
> Jagadeesh Kona (4):
>       clk: qcom: gdsc: Use GenPD hwmode to keep GDSC enabled across suspe=
nd
>       clk: qcom: gcc-glymur: Register set_hwmode_dev callback for USB, PC=
Ie GDSCs
>       clk: qcom: gcc-qcs615: Register set_hwmode_dev callback for USB, PC=
Ie GDSCs
>       clk: qcom: gcc-shikra: Register set_hwmode_dev callback for USB, PC=
Ie GDSCs
>
> Krishna Chaitanya Chundru (1):
>       PCI: qcom: Keep GDSC enabled during non-D3cold suspend
>
> Krishna Kurapati (1):
>       usb: dwc3: qcom: Add support to keep GDSC On during host mode bus s=
uspend
>
> Prashanth K (2):
>       phy: qcom: combo: Keep the PHY GDSC ON during host bus suspend
>       phy: qcom: usb: Keep the PHY GDSC ON during host bus suspend
>
>  drivers/clk/qcom/gcc-glymur.c             | 46 ++++++++++++++++++++++++-=
------
>  drivers/clk/qcom/gcc-qcs615.c             |  3 ++
>  drivers/clk/qcom/gcc-shikra.c             |  3 ++
>  drivers/clk/qcom/gdsc.c                   | 21 ++++++++++++++
>  drivers/clk/qcom/gdsc.h                   |  2 ++
>  drivers/pci/controller/dwc/pcie-qcom.c    |  6 ++++
>  drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++
>  drivers/phy/qualcomm/phy-qcom-qmp-usb.c   | 15 ++++++++++
>  drivers/usb/dwc3/dwc3-qcom.c              |  4 +++
>  9 files changed, 104 insertions(+), 10 deletions(-)
> ---
> base-commit: 47588e4c16d8876d3058bcec030ed8a016794b9e
> change-id: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406
> prerequisite-message-id: 20261113103111.156476-1-prashanth.k@oss.qualcomm=
.com
> prerequisite-patch-id: d39d8cf075595b668e85fbc6c3cf7234c318602e
> prerequisite-patch-id: 5f7421fa9312a84661ff4a87e946f315e8dc27e8
>
> Best regards,
> --
> Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
>

For the series, feel free to add:

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe
